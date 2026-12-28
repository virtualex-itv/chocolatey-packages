Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

function global:au_GetLatest {
  $headers = @{}
  if ($env:github_api_key) { $headers.Authorization = "token $env:github_api_key" }

  # The repository also publishes browser extension releases (v*); only desktop-v* is the Windows app
  $release = @(Invoke-RestMethod 'https://api.github.com/repos/westpoint-io/mimik/releases?per_page=30' -Headers $headers) |
    ForEach-Object { $_ } |
    Where-Object { -not $_.draft -and -not $_.prerelease -and $_.tag_name -match '^desktop-v\d+(\.\d+)+$' } |
    Sort-Object { [version]($_.tag_name -replace '^desktop-v') } -Descending |
    Select-Object -First 1
  if (-not $release) { throw 'No desktop-v* release found in westpoint-io/mimik' }
  $version = $release.tag_name -replace '^desktop-v'

  $asset = $release.assets | Where-Object { $_.name -eq "Mimik-$version.exe" } | Select-Object -First 1
  if (-not $asset) { if (Test-ReleaseAssetsPending $release) { return 'ignore' }; throw "No asset matching 'Mimik-$version.exe' in westpoint-io/mimik" }

  @{
    Version      = $version
    URL64        = $asset.browser_download_url
    Digest64     = $asset.digest
    ReleaseNotes = "https://github.com/westpoint-io/mimik/releases/tag/$($release.tag_name)"
  }
}

function global:au_BeforeUpdate {
  if ($Latest.Digest64 -match '^sha256:(?<sum>[0-9a-fA-F]{64})$') {
    $Latest.Checksum64 = $Matches['sum'].ToLower()
  } else {
    $Latest.Checksum64 = Get-RemoteChecksum $Latest.URL64 -Algorithm 'sha256'
  }
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(?i)(^\`$url64\s*=\s*)'.*'"      = "`${1}'$($Latest.URL64)'"
      "(?i)(^\`$checksum64\s*=\s*)'.*'" = "`${1}'$($Latest.Checksum64)'"
    }
    'mimik.nuspec' = @{
      '(<releaseNotes>)[^<]*(</releaseNotes>)' = "`${1}$($Latest.ReleaseNotes)`${2}"
    }
  }
}

Update-Package -ChecksumFor none -NoReadme
