$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
. (Join-Path $toolsDir 'helpers.ps1')

$url64      = 'https://hermes-assets.nousresearch.com/Hermes-Setup.exe'
$checksum64 = 'cfc818adf831a748c61a407152a03c7a426ebee78f499d20a31fae2b5ac5d827'
$urlMsix      = 'https://hermes-assets.nousresearch.com/releases/tag/rc.3-v1.0.0/HermesBundled-2026.8192.2543.0-win.msixbundle'
$checksumMsix = 'ea60011e7bad22e4e7a02d38e1bd1a311c7e9c65f86baf2be25f7ae623085f45'

$pp = Get-PackageParameters
if ($pp.MSIX -and $pp.Source) { throw 'Use /MSIX or /Source, not both.' }

# Windows refuses MSIX installs from the SYSTEM account, and the app needs Windows 11 22H2.
$isSystem = [Security.Principal.WindowsIdentity]::GetCurrent().IsSystem
$msixSupported = ([Environment]::OSVersion.Version.Build -ge 22621) -and -not $isSystem
$hasSource = Test-Path (Join-Path $hermesHome 'hermes-agent')

if ($pp.MSIX -and -not $msixSupported) { throw '/MSIX needs Windows 11 22H2 or later and cannot run as the SYSTEM account.' }

# An existing install keeps its type unless a parameter asks to change it.
$useMsix = if ($pp.Source) { $false }
  elseif ($pp.MSIX) { $true }
  elseif (-not $msixSupported) { $false }
  elseif ((Test-Path $msixMarker) -or (Get-HermesMsix)) { $true }
  else { -not $hasSource }

if ($useMsix) {
  $version = [version]([regex]::Match($urlMsix, 'HermesBundled-([\d.]+)-win').Groups[1].Value)
  $installed = Get-HermesMsix
  if ($installed -and [version]$installed.Version -ge $version) {
    Write-Host "Hermes MSIX $($installed.Version) is already installed."
  } else {
    $file = Join-Path $env:TEMP "chocolatey\$env:ChocolateyPackageName\HermesBundled-$version.msixbundle"
    Get-ChocolateyWebFile -PackageName $env:ChocolateyPackageName -FileFullPath $file -Url64bit $urlMsix -Checksum64 $checksumMsix -ChecksumType64 'sha256'
    Add-AppxPackage -Path $file -ForceApplicationShutdown
    Remove-Item $file -Force -ErrorAction SilentlyContinue
  }
  New-Item -ItemType File -Path $msixMarker -Force | Out-Null
  if ($hasSource) {
    Write-Host 'Removing the earlier source install; your data is kept.'
    Remove-HermesSource
  }
  return
}

# Hermes-Setup.exe is a Tauri-built GUI bootstrap; its embedded tauri.conf.json
# defines no CLI plugin, so there is no silent flag. AutoHotkey drives the
# 3-screen wizard from the outside.
$ahkScript = Join-Path $toolsDir 'hermes-clickthrough.ahk'

# Locate AutoHotkey v2 (AutoHotkey64.exe). The 'autohotkey' meta dependency may
# resolve to either autohotkey.install (Program Files) or autohotkey.portable
# (under choco's lib dir), so search both.
$candidates = @(
  "$env:ProgramFiles\AutoHotkey\v2\AutoHotkey64.exe"
  "$env:ProgramFiles\AutoHotkey\AutoHotkey64.exe"
  "$env:ChocolateyInstall\lib\autohotkey.portable\tools\AutoHotkey64.exe"
  "$env:ChocolateyInstall\lib\autohotkey\tools\AutoHotkey64.exe"
)
$ahkExe = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $ahkExe) {
  # Last resort: any AutoHotkey64.exe choco knows about
  $ahkExe = Get-ChildItem "$env:ChocolateyInstall\lib" -Filter 'AutoHotkey64.exe' -Recurse -ErrorAction SilentlyContinue |
            Select-Object -First 1 -ExpandProperty FullName
}
if (-not $ahkExe) {
  throw 'Could not locate AutoHotkey64.exe (v2) from the autohotkey dependency.'
}

# The AHK driver's completion signal is the .hermes-bootstrap-complete marker file
# inside %LOCALAPPDATA%\hermes\hermes-agent. On an upgrade, that file from the prior
# install is still on disk - AHK would see it immediately on its first poll and close
# the wizard before the new install ever runs. Remove it up front so AHK only matches
# a fresh marker dropped by the current install.
$marker = Join-Path $env:LOCALAPPDATA 'hermes\hermes-agent\.hermes-bootstrap-complete'
if (Test-Path $marker) {
  Write-Host "Removing previous bootstrap marker so AHK can detect this install's completion."
  Remove-Item $marker -Force -ErrorAction SilentlyContinue
}

$ahkLog = Join-Path $env:TEMP 'hermes-clickthrough.log'

Write-Host "Starting AutoHotkey wizard driver: $ahkScript"
$ahkProc = Start-Process -FilePath $ahkExe -ArgumentList "`"$ahkScript`" `"$marker`" `"$ahkLog`"" -PassThru

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Hermes*'
  silentArgs     = ''
  validExitCodes = @(0, 1)
}

try {
  Install-ChocolateyPackage @packageArgs
} finally {
  if ($ahkProc -and -not $ahkProc.HasExited) {
    Write-Host 'Waiting for click-through driver to finish...'
    $null = $ahkProc | Wait-Process -Timeout 60 -ErrorAction SilentlyContinue
    if (-not $ahkProc.HasExited) {
      Write-Warning 'AutoHotkey driver still running; stopping it.'
      $ahkProc | Stop-Process -Force -ErrorAction SilentlyContinue
    }
  }
  # Echo the driver's trace into the Chocolatey log so a stuck wizard can be diagnosed.
  if (Test-Path $ahkLog) {
    Get-Content $ahkLog | ForEach-Object { Write-Host "  [wizard] $_" }
  }
}

# Sanity check: did install.ps1 actually succeed?
if (-not (Test-Path $marker)) {
  throw "Hermes install did not complete (marker file missing: $marker). Check %LOCALAPPDATA%\hermes\logs\desktop.log for details."
}
Write-Host 'Hermes install confirmed via bootstrap marker.'

# Switching from an MSIX this package installed: remove it now that the source install works.
if (Test-Path $msixMarker) {
  Get-HermesMsix | Remove-AppxPackage
  Remove-Item $msixMarker -Force
}
