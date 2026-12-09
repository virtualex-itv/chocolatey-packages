$ErrorActionPreference = 'Stop'

# Micron's installer is a BitRock one: Chocolatey cannot detect its silent switch, so the
# automatic uninstaller skips it. Run the vendor's own uninstaller from the registry entry.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Micron Storage Executive*'
  fileType       = 'exe'
  silentArgs     = '--mode unattended'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $packageArgs['file'] = $_.UninstallString.Trim('"')
    Uninstall-ChocolateyPackage @packageArgs
  }
  # The BitRock uninstaller hands off to a temporary copy and returns early; wait for it to finish.
  $deadline = (Get-Date).AddMinutes(3)
  while ((Get-Date) -lt $deadline -and (Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName'])) {
    Start-Sleep -Seconds 3
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs['packageName']) has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found! To prevent accidental data loss, no programs will be uninstalled."
  Write-Warning 'Please alert the package maintainer that these keys were matched:'
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
