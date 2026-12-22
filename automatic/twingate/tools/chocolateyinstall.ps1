$ErrorActionPreference = 'Stop';

$url64          = 'https://binaries.twingate.com/client/windows/versions/2026.351.4676/TwingateWindowsInstaller.msi'
$checksum64     = '432c5a00ece56081e24ad80a0cf2480e554cadc0f1cda89124b73ebe2a3ac67a'
$checksumType64 = 'sha256'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = $checksumType64
  softwareName   = 'twingate*'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`" no_optional_updates=true"
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
