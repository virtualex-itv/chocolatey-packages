$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/Kieirra/murmure/releases/download/2.1.0/Murmure_x64.msi'
$checksum64 = '9239508bbee3a67c6ec2658ebe0e0975930a6fce3246e7c0462eab97e6519666'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'murmure*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
