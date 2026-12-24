$ErrorActionPreference = 'Stop'

$url64      = 'https://download.emeditor.com/emed64_26.5.2.msi'
$checksum64 = 'bb61a1e95ec33f41f244481725ec37e2c1d64bcabd30f0c19b206b1eb03f03cd'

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
