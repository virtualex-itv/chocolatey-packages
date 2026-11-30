$ErrorActionPreference = 'Stop'

$url64      = 'https://zoom.us/download/vdi/7.2.10.27220/ZoomVDIUniversalPluginx64.msi?archType=x64'
$checksum64 = '6a75977f2701c55bfd34eb1dafc5d29417dc38b79f32e971df39b1d152c047f4'

if (-not [Environment]::Is64BitOperatingSystem) { throw 'Zoom publishes no 32-bit VDI plugin installer.' }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Zoom VDI Universal Plugin*'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
