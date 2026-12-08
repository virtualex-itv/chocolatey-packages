Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

# Version detection: read the latest GitHub release name (e.g. "Hermes Agent v0.17.0
# (v2026.6.19)"). The old public download page (hermes-agent.nousresearch.com/desktop)
# now 308-redirects to /, which Invoke-WebRequest won't follow cleanly, so the releases
# API is the stable source. The download URL is always-latest (no per-version URL
# exists), so checksum gets recomputed every time a new version is reported.
$releasesApi = 'https://api.github.com/repos/NousResearch/hermes-agent/releases/latest'

function global:au_GetLatest {
  $headers = @{}
  if ($env:github_api_key) { $headers.Authorization = "Bearer $env:github_api_key" }

  $release = Invoke-RestMethod -Uri $releasesApi -Headers $headers
  if ($release.name -notmatch 'Hermes Agent v(\d+\.\d+(?:\.\d+)?)') {
    throw 'Could not find Hermes Agent version in the latest GitHub release name'
  }
  $version = $Matches[1]

  # Normalize to match NuGet's on-disk nupkg filename so AU's GitReleases plugin can find it.
  $version = ConvertTo-NuGetVersion $version

  # MSIX: the vendor's stable channel record points to a build manifest that carries the bundle checksum.
  $base = 'https://hermes-assets.nousresearch.com'
  $channel = Invoke-RestMethod -Uri "$base/releases/channels/stable.json" -UseBasicParsing
  $bytes = (New-Object System.Net.WebClient).DownloadData("$base/$($channel.head.manifestKey)")
  $hash = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($bytes)).Replace('-', '')
  if ($hash -ne $channel.head.sha256) { throw 'The build manifest does not match the checksum in the stable channel record' }
  $manifest = [Text.Encoding]::UTF8.GetString($bytes) | ConvertFrom-Json
  if ((ConvertTo-NuGetVersion $manifest.request.version) -ne $version) {
    Write-Warning "The GitHub release ($version) and the MSIX stable channel ($($manifest.request.version)) differ; waiting."
    return 'ignore'
  }
  $msix = @($manifest.packages | Where-Object { $_.platform -eq 'win32' -and $_.arch -eq 'x64' })[0]
  if (-not $msix.artifact.key -or $msix.artifact.sha256 -notmatch '^[a-f0-9]{64}$') { throw 'No Windows bundle with a checksum in the build manifest' }

  @{
    Version      = $version
    URL64        = "$base/Hermes-Setup.exe"
    URLMsix      = "$base/$($msix.artifact.key)"
    ChecksumMsix = $msix.artifact.sha256
  }
}

function global:au_BeforeUpdate {
  $Latest.Checksum64     = Get-RemoteChecksum $Latest.URL64 -Algorithm SHA256
  $Latest.ChecksumType64 = 'sha256'
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(^\`$url64\s*=\s*)'.*'"      = "`${1}'$($Latest.URL64)'"
      "(^\`$checksum64\s*=\s*)'.*'" = "`${1}'$($Latest.Checksum64)'"
      "(^\`$urlMsix\s*=\s*)'.*'"      = "`${1}'$($Latest.URLMsix)'"
      "(^\`$checksumMsix\s*=\s*)'.*'" = "`${1}'$($Latest.ChecksumMsix)'"
    }
  }
}

Update-Package -ChecksumFor none -NoReadme
