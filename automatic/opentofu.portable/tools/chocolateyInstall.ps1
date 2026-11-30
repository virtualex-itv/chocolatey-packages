$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url32         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_windows_386.zip'
$checksum32    = '746321a4e7e0f4e704819e8466b4c3619016a381d3c5d87909747d3653778f5d'
$url64         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_windows_amd64.zip'
$checksum64    = '69c12bbd6b32a1f65bf7450a81085beae105ba40a06fc9d71f3009eac91182f0'
$urlArm64      = 'https://github.com/opentofu/opentofu/releases/download/v1.13.11/tofu_1.13.11_windows_arm64.zip'
$checksumArm64 = '33e9dababe43f41d4a497e8a6c463a60776a3285fb7d99a4daa3b0a5ba2b36e0'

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
