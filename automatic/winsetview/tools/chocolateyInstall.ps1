$ErrorActionPreference = 'Stop'

$url      = 'https://github.com/LesFerch/WinSetView/releases/download/3.2.2/WinSetView-Setup.exe'
$checksum = '3d5e544d88ccd30ab986b3c5cfcf55387ee632559cbb747586bf65a474ff80e7'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = $url
  checksum       = $checksum
  checksumType   = 'sha256'
  softwareName   = 'WinSetView*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
