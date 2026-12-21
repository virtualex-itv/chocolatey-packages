$ErrorActionPreference  = 'Stop';

$toolsDir               = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url                    = 'https://dl4jz3rbrsfum.cloudfront.net/software/PPP_Windows_v2.7.3.exe'
$checksum               = '0a00f29c5985141f1a02ee74b21d1f00074d897e3b1f6292e6bc88226967a675'
$checksumType           = 'sha256'

$file = Join-Path $toolsDir 'PPP_Windows.exe'

Get-ChocolateyWebFile -PackageName $env:ChocolateyPackageName -FileFullPath $file -Url $url -Checksum $checksum -ChecksumType $checksumType

# The installer launches the app, which would hold Chocolatey's output pipe open and hang a non-interactive install, so run it without inheriting handles.
$process = Start-Process -FilePath $file -ArgumentList '-q' -PassThru
$process.WaitForExit()
# The installer's helper processes can keep the file open for a few seconds.
for ($i = 0; $i -lt 10 -and (Test-Path $file); $i++) {
  Remove-Item $file -Force -ErrorAction SilentlyContinue
  if (Test-Path $file) { Start-Sleep -Seconds 3 }
}
if ($process.ExitCode -ne 0) { throw "PowerPanel Personal setup failed with exit code $($process.ExitCode)." }
