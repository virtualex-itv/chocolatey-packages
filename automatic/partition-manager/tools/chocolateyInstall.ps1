$ErrorActionPreference = 'Stop'

$url64            = 'https://dl.paragon-software.com/demo/Paragon-1081-FRU_WinInstallDemo_x64.exe'
$checksum64       = '07f049522c901624007b42426add7b3c15f707ccc37e973ba94ecdf82d70f0ca'
$urlArm64         = 'https://dl.paragon-software.com/demo/Paragon-1081-FRU_WinInstallDemo_arm64.exe'
$checksumArm64    = '3e17a13289dc6b5b3ed90993857b4d4dd8ff4a5f1a1c977c5ba252d306610cd5'

# Chocolatey runs as an emulated x64 process on ARM64 Windows, so read the CPU name instead of PROCESSOR_ARCHITECTURE.
$isArm64 = $env:PROCESSOR_IDENTIFIER.StartsWith('ARMv')

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = if ($isArm64) { $urlArm64 } else { $url64 }
  checksum64     = if ($isArm64) { $checksumArm64 } else { $checksum64 }
  checksumType64 = 'sha256'
  softwareName   = 'Paragon Partition Manager*'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0, 3010)
}

Install-ChocolateyPackage @packageArgs

Write-Warning 'On first launch Paragon Partition Manager asks you to sign in with a Google or Microsoft account to start an evaluation period. It is free for personal and home use only.'
