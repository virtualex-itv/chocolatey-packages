$ErrorActionPreference = 'Stop'

$url32         = 'https://github.com/pkgconf/pkgconf/releases/download/pkgconf-3.0.12/pkgconf-x86-3.0.12.msi'
$checksum32    = '591f3e6c22ceeaae7e71d011918eebeb8e7fcea423d050df28258361a79074c2'
$url64         = 'https://github.com/pkgconf/pkgconf/releases/download/pkgconf-3.0.12/pkgconf-x64-3.0.12.msi'
$checksum64    = 'bba55e813ec77819eb701e87cd26c4fe78ad0b050d83bf759bddc5bfaae81ad6'
$urlArm64      = 'https://github.com/pkgconf/pkgconf/releases/download/pkgconf-3.0.12/pkgconf-arm64-3.0.12.msi'
$checksumArm64 = '758fbcc762ddab93b0bc2f88f347f812cfbb6a486fbb67c79e19a3a424a5c2ab'

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so PROCESSOR_ARCHITECTURE reads AMD64 there
$isArm64 = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url            = $url32
  checksum       = $checksum32
  checksumType   = 'sha256'
  url64bit       = if ($isArm64) { $urlArm64 }      else { $url64 }
  checksum64     = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType64 = 'sha256'
  softwareName   = 'pkgconf*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

# The MSI cannot replace the tools while one of them is running.
Get-Process -Name 'pkgconf', 'pkg-config', 'bomtool', 'spdxtool', 'pccritic' -ErrorAction SilentlyContinue | Stop-Process -Force

Install-ChocolateyPackage @packageArgs
