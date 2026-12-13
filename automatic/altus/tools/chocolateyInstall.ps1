$ErrorActionPreference = 'Stop'

$url64      = 'https://github.com/amanharwara/altus/releases/download/5.11.0/Altus-Setup-5.11.0.exe'
$checksum64 = '25cea9bfe108ca44df35321fd785c03d914a5edfe1d8c2edeefdf743248533f1'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  softwareName   = 'Altus*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

# The installer cannot replace files of a running Altus.
Get-Process -Name 'Altus' -ErrorAction SilentlyContinue | Stop-Process -Force

Install-ChocolateyPackage @packageArgs
