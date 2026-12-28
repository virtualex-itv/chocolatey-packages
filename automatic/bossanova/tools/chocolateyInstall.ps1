$ErrorActionPreference = 'Stop'

$url64      = 'https://bsnv.app/releases/windows-x64/0.1.55/Bossanova-Setup.exe'
$checksum64 = 'af961c4d311ae872ac137dec10c784fa2fe3e75b7e35d05ed5575fab9e8a379b'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Bossanova*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Write-Warning 'Bossanova needs a TINYGEM account (the free tier works) and checks its license online from time to time.'

Install-ChocolateyPackage @packageArgs
