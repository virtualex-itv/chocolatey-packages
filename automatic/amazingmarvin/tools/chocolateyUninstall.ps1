$ErrorActionPreference = 'Stop'

# Only Marvin's own install folder, never a process that merely shares the name
Get-Process -ErrorAction SilentlyContinue |
  Where-Object { $_.Path -and $_.Path -like "$env:LOCALAPPDATA\Programs\Marvin\*" } |
  Stop-Process -Force -ErrorAction SilentlyContinue

[array]$key = Get-UninstallRegistryKey -SoftwareName 'Marvin *'

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    # UninstallString: "...\Programs\Marvin\Uninstall Marvin.exe" /currentuser
    $file = $_.UninstallString -replace '^"([^"]+)".*$', '$1'
    Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName `
      -FileType 'exe' `
      -SilentArgs '/currentuser /S' `
      -ValidExitCodes @(0) `
      -File $file

    # The vendor uninstaller hands off to a copy of itself and returns before the files are gone
    $exe = Join-Path (Split-Path $file) 'Marvin.exe'
    for ($i = 0; (Test-Path $exe) -and $i -lt 60; $i++) { Start-Sleep -Seconds 2 }
    if (Test-Path $exe) { Write-Warning "$exe is still present; the uninstaller may still be running." }
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found - no action taken."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
