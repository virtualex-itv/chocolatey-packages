$ErrorActionPreference = 'Stop'

# Removes the Hermes program and keeps the user's data (config, secrets, chats, memories, profiles).
$hermesHome = if ($env:HERMES_HOME) { $env:HERMES_HOME } else { Join-Path $env:LOCALAPPDATA 'hermes' }
$hermesHome = $hermesHome.TrimEnd('\')

function Stop-HermesProcess {
  Get-Process -ErrorAction SilentlyContinue |
    Where-Object { $_.Path -and $_.Path -like "$hermesHome\*" } |
    Stop-Process -Force -ErrorAction SilentlyContinue
  Start-Sleep -Seconds 2
}

if (-not (Test-Path $hermesHome)) {
  Write-Warning "Hermes install path not found at $hermesHome - assuming already uninstalled."
} else {
  Stop-HermesProcess

  # Hermes' own uninstaller removes the gateway service, PATH entries and code, and keeps data without --full.
  $launcher = Join-Path $hermesHome 'bin\hermes.exe'
  if (Test-Path $launcher) {
    Write-Host 'Running: hermes uninstall --yes'
    $env:PYTHONIOENCODING = 'utf-8'
    $ErrorActionPreference = 'Continue'
    & $launcher uninstall --yes 2>&1 | ForEach-Object { Write-Host "  $_" }
    $ErrorActionPreference = 'Stop'
    if ($LASTEXITCODE -ne 0) { Write-Warning "hermes uninstall exited with $LASTEXITCODE; removing the program files directly." }
    Stop-HermesProcess
  }

  $programItems = @('hermes-agent', 'bin', 'git', 'node', 'gateway-service', 'bootstrap-cache', 'hermes-setup.exe')
  # The MSIX app, if also installed, shares the downloaded tools folder.
  if (-not (Get-AppxPackage -Name 'NousResearch.HermesBundled' -ErrorAction SilentlyContinue)) { $programItems += 'tools' }

  $leftover = @()
  foreach ($item in $programItems) {
    $path = Join-Path $hermesHome $item
    if (-not (Test-Path $path)) { continue }
    if (Test-Path $path -PathType Container) {
      # rmdir with the \\?\ prefix handles long paths and does not follow junctions.
      & cmd.exe /d /c "rmdir /s /q `"\\?\$path`" 2>nul"
    } else {
      Remove-Item $path -Force -ErrorAction SilentlyContinue
    }
    if (Test-Path $path) { $leftover += $path }
  }
  if ($leftover) {
    throw "Could not remove: $($leftover -join ', '). Close anything using these files and run the uninstall again."
  }
}

# Remove shortcuts that point into the Hermes folder
$shell = New-Object -ComObject WScript.Shell
foreach ($folder in 'Programs', 'Desktop', 'Startup') {
  Get-ChildItem ([Environment]::GetFolderPath($folder)) -Filter '*.lnk' -ErrorAction SilentlyContinue |
    Where-Object { $shell.CreateShortcut($_.FullName).TargetPath -like "$hermesHome\*" } |
    Remove-Item -Force
}

# Remove user PATH entries for Hermes folders that no longer exist
$userPath = [System.Environment]::GetEnvironmentVariable('Path', 'User')
if ($userPath) {
  $cleaned = ($userPath -split ';' | Where-Object { $_ -and -not ($_ -like "$hermesHome\*" -and -not (Test-Path $_)) }) -join ';'
  if ($cleaned -ne $userPath) {
    [System.Environment]::SetEnvironmentVariable('Path', $cleaned, 'User')
    Write-Host 'Removed Hermes entries from user PATH.'
  }
}

if (Test-Path $hermesHome) {
  Write-Host "Your Hermes data was kept in $hermesHome. Delete that folder to remove it as well."
}
