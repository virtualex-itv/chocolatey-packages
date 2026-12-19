$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/e65mvix7xfn4hi42qbek6shndy_1.29.2/GeminiSetup-1.29.2_uncompressed.exe'
$checksum64 = 'b54523fdb2297ec3f27a090e906392ac9badfb81e06b92e6ab992fad6a1ddfde'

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
