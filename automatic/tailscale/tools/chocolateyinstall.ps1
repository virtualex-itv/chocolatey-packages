$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$urlArm64      = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-arm64.msi'
$checksumArm64 = '366413e70031a8f1768a1b30e0b836b7339e62160796451412561ca716073338'
$url32         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-x86.msi'
$checksum32    = '2cfc70c48dc47d700b390e5209ab5c75c10a0d4ee3ff16758c0906cabfe5c92d'
$url64         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.4-amd64.msi'
$checksum64    = '9686848637e3f499532ef714bfe30709b15515f2b9a7173da95cc0ca549ac3ad'

$packageArgs = @{
  SoftwareName   = 'Tailscale'
  PackageName    = $env:ChocolateyPackageName
  UnzipLocation  = $toolsDir
  FileType       = 'msi'
  SilentArgs     = '/quiet'
  ValidExitCodes = @(0)
}

if ($env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')) {
  $packageArgs += @{
    Url          = $urlArm64
    Checksum     = $checksumArm64
    ChecksumType = 'sha256'
  }
}
else {
  $packageArgs += @{
    Url            = $url32
    Checksum       = $checksum32
    ChecksumType   = 'sha256'
    Url64Bit       = $url64
    Checksum64     = $checksum64
    ChecksumType64 = 'sha256'
  }
}

Install-ChocolateyPackage @packageArgs
