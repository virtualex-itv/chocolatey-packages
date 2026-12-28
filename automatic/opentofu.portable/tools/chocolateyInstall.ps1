$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url32         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.14/tofu_1.13.14_windows_386.zip'
$checksum32    = '6df756cb5e89ff19500434523c453765e24539352eed63c74548a7f4812a58eb'
$url64         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.14/tofu_1.13.14_windows_amd64.zip'
$checksum64    = 'd803a2a1c26d5ee24d492efc1d14742ea62a77af2f008db0704caccbfcbaf6aa'
$urlArm64      = 'https://github.com/opentofu/opentofu/releases/download/v1.13.14/tofu_1.13.14_windows_arm64.zip'
$checksumArm64 = 'b91141a95c86adcea4994deffadf4afbb8f15f57fc3f07f669c08f3cdf874b93'

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so PROCESSOR_ARCHITECTURE reads AMD64 there
$isArm64 = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = $url32
  checksum       = $checksum32
  checksumType   = 'sha256'
  url64bit       = if ($isArm64) { $urlArm64 }      else { $url64 }
  checksum64     = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
