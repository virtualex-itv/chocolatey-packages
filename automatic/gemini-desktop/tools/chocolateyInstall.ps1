$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/n5cemz4nyov2mper5ufc5uhigy_1.26.0/GeminiSetup-1.26.0_uncompressed.exe'
$checksum64 = '447a9e5c143667132b7e7f36b986bb2149cb3ac50a1bb1f2dd3210ad15c0541b'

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
