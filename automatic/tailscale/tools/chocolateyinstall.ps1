$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$urlArm64      = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.3-arm64.msi'
$checksumArm64 = '5f4074b95fa03cec789f0b43f1bc37965b3e8ffa610992d79432e1e205bc59d1'
$url32         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.3-x86.msi'
$checksum32    = '77da617c1538ea6eca6b6ae671891486d5993506ac04959521c8e4a54ae2da64'
$url64         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.3-amd64.msi'
$checksum64    = 'e395695f0dda1d6cbf50331f497c64de67afa2033d5f23bcb80c17e5d84e8f2f'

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
