$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/bbjau74bw5vuov7rllvmsictoy_1.28.1/GeminiSetup-1.28.1_uncompressed.exe'
$checksum64 = 'b71149fcce28090bcf6d898201393b7fd5eafecf2d2dd78d15ea90bedb0e3a2a'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Gemini*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
