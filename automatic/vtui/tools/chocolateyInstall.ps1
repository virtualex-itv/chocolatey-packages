$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url64         = 'https://github.com/noclue/vtui/releases/download/v0.2.11/vtui-x86_64-pc-windows-msvc.zip'
$checksum64    = '25f3983ee3d582d30aba0bc4eff4da16bc480e1d42c0aaf72edef41e96d15820'
$urlArm64      = 'https://github.com/noclue/vtui/releases/download/v0.2.11/vtui-aarch64-pc-windows-msvc.zip'
$checksumArm64 = 'fa2c8e06ecbc334beb5a84dc8f93f889180c6765d221feee6512b1664bdb47a1'

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so PROCESSOR_ARCHITECTURE reads AMD64 there
$isArm64  = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = if ($isArm64) { $urlArm64 }      else { $url64 }
  checksum      = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType  = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
