$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/westpoint-io/mimik/releases/download/desktop-v1.5.0/Mimik-1.5.0.exe'
$checksum64 = '4751497205f4ed8894d721f608723e176bb0542862df175d0e21328a52d7db22'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Mimik*'
  # NSIS: without /allusers the installer crashes when run silently elevated
  silentArgs     = '/allusers /S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
