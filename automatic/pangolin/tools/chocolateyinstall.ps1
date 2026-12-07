$ErrorActionPreference = 'Stop';

$url64      = 'https://github.com/fosrl/windows-linux/releases/download/windows-0.19.0/pangolin-amd64-0.19.0.msi'
$checksum64 = 'cf6a3f2f81d197bb72c327377d6651907d78fef04f569085d5140fa8ac7ba2de'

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
