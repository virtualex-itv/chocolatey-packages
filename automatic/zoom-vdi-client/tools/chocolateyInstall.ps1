$ErrorActionPreference = 'Stop'

$url64      = 'https://zoom.us/download/vdi/7.2.10.27220/ZoomInstallerVDI.msi?archType=x64'
$checksum64 = 'eff98dd92d78969f4d3a11aeb1a7f30b137111bd8e095c741a9d528acdafdd27'

if (-not [Environment]::Is64BitOperatingSystem) { throw 'Zoom publishes no 32-bit VDI client installer.' }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Zoom VDI Workplace*'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
