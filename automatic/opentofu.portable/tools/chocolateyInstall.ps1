$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url32         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.13/tofu_1.13.13_windows_386.zip'
$checksum32    = 'e41c88354af09fd2735b5589fbc4d1c9982cb121a9fb8574dc272dccb5e99336'
$url64         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.13/tofu_1.13.13_windows_amd64.zip'
$checksum64    = '3ce26749607c2068d12be62b618bd725284884c81f5a2ef76332c00b652bf950'
$urlArm64      = 'https://github.com/opentofu/opentofu/releases/download/v1.13.13/tofu_1.13.13_windows_arm64.zip'
$checksumArm64 = 'dad92985c81a87c8f8a31efdf88b3051bbdc59f1f72b7bb4f393d428ba911f55'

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
