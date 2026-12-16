$ErrorActionPreference = 'Stop'

$url64      = 'https://download.emeditor.com/emed64_26.5.0.msi'
$checksum64 = '8df4ec00ed007f399cf0c954a6c9687589bb3a3cdafa542b29acc1c88615283e'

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
