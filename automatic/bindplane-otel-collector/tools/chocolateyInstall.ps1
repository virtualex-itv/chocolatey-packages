$ErrorActionPreference = 'Stop'

$url64         = 'https://github.com/observIQ/bindplane-otel-collector/releases/download/v1.115.0/observiq-otel-collector.msi'
$checksum64    = 'dd4c24e2837e05fc8bc08f14f5b8f0acb33a62fa7c004bd70c551dbf7c927077'
$urlArm64      = 'https://github.com/observIQ/bindplane-otel-collector/releases/download/v1.115.0/observiq-otel-collector-arm64.msi'
$checksumArm64 = '437e03649f1bb93b1d5831b98cd3185a39e2854c4b94e8f1d5c74781dd1415d8'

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
