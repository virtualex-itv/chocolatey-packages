$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$urlArm64      = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.5-arm64.msi'
$checksumArm64 = '159420fbec0c1df5c3b60680e8b29c70053ec41053cb3e2538290f93a8f5159a'
$url32         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.5-x86.msi'
$checksum32    = '46277ef365084c00556ebc5952a53e7522be2d5cfe9959492923f61a30e9a252'
$url64         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.5-amd64.msi'
$checksum64    = 'd1ac89d55bbc069f17edc3b8f6cb5f22c279b91b39bec9b6c3bda0de9e9aeb9d'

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
