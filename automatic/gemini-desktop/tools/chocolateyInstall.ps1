$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/byfswd2iiuuczycrxi53j6fpdq_1.24.1/GeminiSetup-1.24.1_uncompressed.exe'
$checksum64 = 'c0b749eef8de1648240a591223b2f60fdeb23e949b7684e7481cc679e4fc12cd'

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
