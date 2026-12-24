$ErrorActionPreference = 'Stop'

$url64      = 'https://download.emeditor.com/emed64_26.5.3.msi'
$checksum64 = '52f5250ef9eecf3c7fb6e6f25a8b2ea73cb9a3ad3643e16fec10be879ea1d640'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'EmEditor*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
