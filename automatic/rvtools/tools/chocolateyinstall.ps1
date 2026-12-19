$ErrorActionPreference  = 'Stop';

$toolsDir               = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url                    = 'https://downloads.dell.com/rvtools/rvtools4.8.2.msi'
$checksum               = 'af9992080f8f449b83c62ef4fae258c7bfae66c640be3b9b414798f4f81eca58'
$checksumType           = 'sha256'

$packageArgs = @{
  packageName           = $env:ChocolateyPackageName
  unzipLocation         = $toolsDir
  fileType              = 'msi'
  softwareName          = 'RVTools*'
  url                   = $url
  checksum              = $checksum
  checksumType          = $checksumType
  silentArgs            = "/qn REBOOT=ReallySuppress"
  validExitCodes        = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    # Work on a copy so the product code never leaks into the install arguments below
    $uninstallArgs = $packageArgs.Clone()
    $uninstallArgs['file'] = "$($_.UninstallString)"
    if ($uninstallArgs['fileType'] -eq 'MSI') {
      $uninstallArgs['silentArgs'] = "$($_.PSChildName) $($uninstallArgs['silentArgs'])"

      $uninstallArgs['file'] = ''
    }

    Write-Host "`n$env:ChocolateyPackageName installation found, uninstalling prior to upgrade...`n" -ForegroundColor Yellow
    Uninstall-ChocolateyPackage @uninstallArgs
  }
} else {
  Write-Host "`nNo previous installation of $env:ChocolateyPackageName found, proceeding with installation...`n" -ForegroundColor Green
}

Install-ChocolateyPackage @packageArgs
