$ErrorActionPreference = 'Stop'

$url      = 'https://s3.amazonaws.com/amazingmarvin/Marvin+Setup+1.72.1.exe'
$checksum = 'bbb11a022e5fc7138ad528b22cec1dccb53764b992f21e8742ef26b01ea70b4f'

$file = Get-ChocolateyWebFile -PackageName $env:ChocolateyPackageName `
  -FileFullPath (Join-Path $env:TEMP "$env:ChocolateyPackageName-$env:ChocolateyPackageVersion.exe") `
  -Url $url `
  -Checksum $checksum `
  -ChecksumType 'sha256'

# The vendor installer sometimes crashes (0xC0000005) before installing anything, so try up to 3 times.
# It is started directly because a failed Chocolatey helper call marks the package failed even if a retry works.
foreach ($attempt in 1..3) {
  # NSIS per-user install: /allusers can crash the same way
  $process = Start-Process -FilePath $file -ArgumentList '/S' -PassThru
  $null = $process.Handle
  $process.WaitForExit()
  if ($process.ExitCode -ne -1073741819 -or $attempt -eq 3) { break }
  Write-Warning "The installer crashed; retrying (attempt $($attempt + 1) of 3)."
  Start-Sleep -Seconds 10
}

if ($process.ExitCode -ne 0) {
  Set-PowerShellExitCode $process.ExitCode
  throw "The installer failed with exit code $($process.ExitCode)."
}

Write-Warning 'Amazing Marvin has a 14-day free trial; a subscription or lifetime plan is required afterwards.'
