$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
. (Join-Path $toolsDir 'helpers.ps1')

$msix = Get-HermesMsix
if ($msix -and (Test-Path $msixMarker)) {
  Write-Host "Removing the Hermes MSIX app $($msix.Version)..."
  $msix | Remove-AppxPackage
} elseif ($msix) {
  Write-Warning 'The Hermes MSIX app was not installed by this package and is left in place.'
}
Remove-Item $msixMarker -Force -ErrorAction SilentlyContinue

if (-not (Test-Path $hermesHome)) {
  Write-Warning "Hermes install path not found at $hermesHome - assuming already uninstalled."
  return
}

# Without a source checkout, the folders next to an MSIX app that stays installed belong to that app.
if ((Test-Path (Join-Path $hermesHome 'hermes-agent')) -or -not (Get-HermesMsix)) {
  Remove-HermesSource
}

Write-Host "Your Hermes data was kept in $hermesHome. Delete that folder to remove it as well."
