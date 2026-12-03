$ErrorActionPreference = 'Stop'

$url64         = 'https://github.com/observIQ/bindplane-otel-collector/releases/download/v1.114.1/observiq-otel-collector.msi'
$checksum64    = 'b7cde89279fe56f8bf232688c9dd1d93939bae66be1634db999d210298049689'
$urlArm64      = 'https://github.com/observIQ/bindplane-otel-collector/releases/download/v1.114.1/observiq-otel-collector-arm64.msi'
$checksumArm64 = 'a612cf4ecd25c8282bf1766e87272dd2068b1cabb32cdcc447acc02b86e277d5'

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so PROCESSOR_ARCHITECTURE reads AMD64 there
$isArm64 = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = if ($isArm64) { $urlArm64 }      else { $url64 }
  checksum64     = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType64 = 'sha256'
  softwareName   = 'observIQ Distro for OpenTelemetry Collector*'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
