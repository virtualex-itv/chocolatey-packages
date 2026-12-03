$ErrorActionPreference = 'Stop'

$toolsDir              = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url                   = 'https://download01.logi.com/web/ftp/pub/techsupport/optionsplus/logioptionsplus_installer.exe'
$checksum              = '76CEEF2C2E1D6F5A7FAC12F9B578065B59C766C12F6340ACC32C1129F2685FC9'
$checksumType          = 'sha256'
$urlOffline            = 'https://download01.logi.com/web/ftp/pub/techsupport/optionsplus/logioptionsplus_installer_offline.exe'
$checksumOffline       = 'D26FB48F5EA0C219D3657FA51C7E9EC0F24D0562F61A4EED4B6159ACB0540B8E'

$pp = Get-PackageParameters

# /Offline installs from Logitech's full offline installer, which needs no internet access during setup.
if ($pp.Offline) {
  Write-Host 'Using the Logi Options+ offline installer (/Offline).'
  $url      = $urlOffline
  $checksum = $checksumOffline
}

$packageArgs = @{
  packageName        = $env:ChocolateyPackageName
  unzipLocation      = $toolsDir
  fileType           = 'exe'
  softwareName       = "Logi Options+*"
  url                = $url
  checksum           = $checksum
  checksumType       = $checksumType
  silentArgs         = '/quiet'
  validExitCodes     = @(0, 3010, 1641)
}

# operating system check
$WindowsVersion=[Environment]::OSVersion.Version
if ($WindowsVersion.Major -ne "10") {
  throw "This package requires Windows 10 or Windows 11."
}

Install-ChocolateyPackage @packageArgs
