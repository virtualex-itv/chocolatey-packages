$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/b3vw2k5rlifwe5wheu6i7xbwtu_1.29.3/GeminiSetup-1.29.3_uncompressed.exe'
$checksum64 = 'abab907a32266c5f38076a5b552638310a63d1905ee2c90ea4a8be0ae18cc926'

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
