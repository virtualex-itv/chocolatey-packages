$ErrorActionPreference = 'Stop'

$url64      = 'https://download.emeditor.com/emed64_26.5.4.msi'
$checksum64 = '8a47bc373c92e0e5625cd501c82bdbebb390c8b70bdff2a17f6162dc40417a26'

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
