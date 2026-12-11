$ErrorActionPreference = 'Stop';

$url64      = 'https://github.com/fosrl/windows-linux/releases/download/windows-0.19.2/pangolin-amd64-0.19.2.msi'
$checksum64 = '9161fb8aec923e8a4b12304a249c0176a5fcba094a47e685d9602a7dc8c92761'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Pangolin*'
  silentArgs     = '/quiet'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
