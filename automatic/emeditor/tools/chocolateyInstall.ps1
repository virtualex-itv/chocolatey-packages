$ErrorActionPreference = 'Stop'

$url64      = 'https://download.emeditor.com/emed64_26.5.1.msi'
$checksum64 = 'b6f2b1db095f4ce85b7cf21b82522408bd13ef327417a4e4d494dc123463c631'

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
