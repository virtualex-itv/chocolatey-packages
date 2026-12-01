$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url64         = 'https://github.com/FiloSottile/age/releases/download/v1.4.0/age-v1.4.0-windows-amd64.zip'
$checksum64    = '127128b0b996b289f83515cf623665c720260cbfbb3546fbf5954e5f50b7b45f'
$urlArm64      = 'https://github.com/FiloSottile/age/releases/download/v1.4.0/age-v1.4.0-windows-arm64.zip'
$checksumArm64 = '30ba340886f9841ba92b6b53c486356ba80d6f8646894e7397cce73d7b5d22a3'

if (-not [Environment]::Is64BitOperatingSystem) { throw 'age publishes no 32-bit Windows build.' }

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so PROCESSOR_ARCHITECTURE reads AMD64 there
$isArm64 = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = if ($isArm64) { $urlArm64 }      else { $url64 }
  checksum      = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType  = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
