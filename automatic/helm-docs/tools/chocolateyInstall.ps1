$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$url64      = 'https://github.com/norwoodj/helm-docs/releases/download/v1.16.1/helm-docs_1.16.1_Windows_x86_64.tar.gz'
$checksum64 = 'efa5e78900955186fceeffbf54a08f6f4b872466e289e5ed48a070ff1de1df14'

# The download is a .tar.gz, so it is unpacked in two steps.
$tempDir = Join-Path $env:TEMP "$env:ChocolateyPackageName-$env:ChocolateyPackageVersion"

$gzip = Get-ChocolateyWebFile -PackageName $env:ChocolateyPackageName `
  -FileFullPath (Join-Path $tempDir 'helm-docs.tar.gz') `
  -Url64bit $url64 `
  -Checksum64 $checksum64 `
  -ChecksumType64 'sha256'

Get-ChocolateyUnzip -FileFullPath $gzip -Destination $tempDir
Get-ChocolateyUnzip -FileFullPath (Join-Path $tempDir 'helm-docs.tar') -Destination $toolsDir -PackageName $env:ChocolateyPackageName

Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
