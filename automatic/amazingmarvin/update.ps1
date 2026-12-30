Import-Module Chocolatey-AU

function global:au_GetLatest {
  # The vendor's electron-updater feed; the S3 object is served as binary, so decode it
  $raw = (Invoke-WebRequest 'http://amazingmarvin.s3-website-us-east-1.amazonaws.com/latest.yml' -UseBasicParsing).Content
  if ($raw -is [byte[]]) { $raw = [Text.Encoding]::UTF8.GetString($raw) }
  if ($raw -notmatch '(?m)^version:\s*(\d+(?:\.\d+)+)\s*$') { throw 'No version found in latest.yml' }
  $version = $Matches[1]
  if ($raw -notmatch '(?m)^sha512:\s*(\S+)\s*$') { throw 'No sha512 found in latest.yml' }

  @{
    Version  = $version
    URL32    = "https://s3.amazonaws.com/amazingmarvin/Marvin+Setup+$version.exe"
    Digest   = $Matches[1]
  }
}

function global:au_BeforeUpdate {
  $file = Join-Path ([IO.Path]::GetTempPath()) "marvin-$($Latest.Version).exe"
  try {
    Invoke-WebRequest $Latest.URL32 -OutFile $file -UseBasicParsing
    $sha512 = [Convert]::ToBase64String([Security.Cryptography.SHA512]::Create().ComputeHash([IO.File]::ReadAllBytes($file)))
    if ($sha512 -cne $Latest.Digest) { throw 'Installer does not match the sha512 in latest.yml' }
    $Latest.Checksum32 = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower()
  } finally {
    Remove-Item $file -Force -ErrorAction SilentlyContinue
  }
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(?i)(^\`$url\s*=\s*)'.*'"      = "`${1}'$($Latest.URL32)'"
      "(?i)(^\`$checksum\s*=\s*)'.*'" = "`${1}'$($Latest.Checksum32)'"
    }
  }
}

Update-Package -ChecksumFor none -NoReadme
