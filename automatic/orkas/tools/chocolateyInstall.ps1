$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/Orkas-AI/Orkas/releases/download/v2026.12.10/Orkas.Setup.3.0.0.exe'
$checksum64 = '1374c7d015e395cc05ef2276912ae1267532f6a320473d51304b4baedfb8a2e8'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Orkas*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
