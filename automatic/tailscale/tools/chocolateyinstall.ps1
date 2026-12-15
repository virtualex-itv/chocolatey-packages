$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$urlArm64      = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-arm64.msi'
$checksumArm64 = 'a1eee062b29e7cb4464e212d29aa7f2c7dad526ba2ac710d1d8070515e0b0e99'
$url32         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-x86.msi'
$checksum32    = '3a0e9ac581a2e2e98b7ce4347beb3f6d81d1e73fab65c170c0e93fe8cce0ce71'
$url64         = 'https://pkgs.tailscale.com/stable/tailscale-setup-1.106.6-amd64.msi'
$checksum64    = '9b7bef47bc3b6eb717118fc591413321eb0737c59b801c5347ec71dd25cab38b'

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
