$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/ktgw0316/LightZone/releases/download/v5.1.2/LightZone-5.1.2-20261222T135702-windows-64bit.msi'
$checksum64 = '4d0ff0c8c86c660d4779d64a4fb105aa864fe447f0195431eec38d45eebf743b'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'LightZone*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
