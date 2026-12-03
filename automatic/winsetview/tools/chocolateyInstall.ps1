$ErrorActionPreference = 'Stop'

$url      = 'https://github.com/LesFerch/WinSetView/releases/download/3.3.0/WinSetView-Setup.exe'
$checksum = 'd2e4f7f6e7fdfc2a0eb3f9fc94f26921919783cf539e16de881b33467aa07abd'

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
