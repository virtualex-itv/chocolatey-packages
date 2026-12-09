$ErrorActionPreference  = 'Stop';

$toolsDir               = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url                    = 'https://assets.micron.com/adobe/assets/urn:aaid:aem:8e3fe14b-28ec-45e4-8274-1cad23b5ada0/renditions/original/as/storage-executive-12-11-112026-01-windows-64bit-setup.exe'
$checksum               = 'b4b765452c1c6b21e99c55f730b0e288b90fb70561af4b02d3322b8a5b380708'
$checksumType           = 'sha256'

$packageArgs = @{
  packageName           = $env:ChocolateyPackageName
  unzipLocation         = $toolsDir
  fileType              = 'exe'
  softwareName          = "Micron Storage Executive*"
  url                   = $url
  checksum              = $checksum
  checksumType          = $checksumType
  silentArgs            = '--mode unattended'
  validExitCodes        = @(0)
}

Install-ChocolateyPackage @packageArgs
