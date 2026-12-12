$ErrorActionPreference = 'Stop'

$url64      = 'https://dl.google.com/release2/Google%20DeepMind/i33wzgastro4fkxl34gfxj4rc4_1.27.4/GeminiSetup-1.27.4_uncompressed.exe'
$checksum64 = '45ab8e3efe46777b41c5e97f817599669fa4a7a9dbf98ffe46c37c906023c77f'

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
