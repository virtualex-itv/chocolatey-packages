$ErrorActionPreference = 'Stop';

$url64      = 'https://github.com/fosrl/windows-linux/releases/download/windows-0.18.0/pangolin-amd64-0.18.0.msi'
$checksum64 = '1562e716c7ca1e0b81439a363d0ff4bd293e7a5e1b6cc50810564361f7d909d0'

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
