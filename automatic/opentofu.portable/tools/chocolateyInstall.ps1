$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url32         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.12/tofu_1.13.12_windows_386.zip'
$checksum32    = 'e50239362bb97170fe7faa69237fa8517bc88be349ed7fdf6d8fd47deee4382d'
$url64         = 'https://github.com/opentofu/opentofu/releases/download/v1.13.12/tofu_1.13.12_windows_amd64.zip'
$checksum64    = '94cda459f6162a50fe1885dfc56ef38fd5407bccc61eea54bad82259d8397489'
$urlArm64      = 'https://github.com/opentofu/opentofu/releases/download/v1.13.12/tofu_1.13.12_windows_arm64.zip'
$checksumArm64 = 'cedb739ff68b08641bb4943ae33b599c45e3a4dc9a6a4191d9415bd10bf972a5'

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
