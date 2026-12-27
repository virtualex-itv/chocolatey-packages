$ErrorActionPreference = 'Stop'

# helm-docs is a portable package with no uninstall entry.
# helm-docs.exe must not be running or its folder cannot be deleted.
Get-Process -Name 'helm-docs' -ErrorAction SilentlyContinue | Stop-Process -Force

Uninstall-ChocolateyZipPackage -PackageName $env:ChocolateyPackageName -ZipFileName 'helm-docs.tar'
