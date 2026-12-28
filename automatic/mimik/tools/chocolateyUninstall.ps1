$ErrorActionPreference = 'Stop'

# Only Mimik's own install folder, never a process that merely shares the name
Get-Process -ErrorAction SilentlyContinue |
  Where-Object { $_.Path -and $_.Path -like "$env:ProgramFiles\Mimik\*" } |
  Stop-Process -Force -ErrorAction SilentlyContinue

[array]$key = Get-UninstallRegistryKey -SoftwareName 'Mimik *'

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    # UninstallString: "C:\Program Files\Mimik\Uninstall Mimik.exe" /allusers
    $file = $_.UninstallString -replace '^"([^"]+)".*$', '$1'
    Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName `
      -FileType 'exe' `
      -SilentArgs '/allusers /S' `
      -ValidExitCodes @(0) `
      -File $file
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found - no action taken."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
