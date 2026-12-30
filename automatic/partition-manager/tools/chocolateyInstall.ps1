$ErrorActionPreference = 'Stop'

$url64            = 'https://dl.paragon-software.com/demo/Paragon-1081-FRU_WinInstallDemo_x64.exe'
$checksum64       = 'c4b586afc4be78bd77470a802a91156537f3852b2f01d8e6f2e5760a5e950422'
$urlArm64         = 'https://dl.paragon-software.com/demo/Paragon-1081-FRU_WinInstallDemo_arm64.exe'
$checksumArm64    = 'bd94c562e036c4f9318b3c0d23ff341a390c316d8d02b12e9bae05c50e70d5ef'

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
