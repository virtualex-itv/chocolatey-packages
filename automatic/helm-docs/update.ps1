Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot\..\..\scripts\au_extensions.psm1"

function global:au_GetLatest {
  $release = Get-GitHubRelease norwoodj helm-docs
  $version = $release.tag_name.TrimStart('v')

  $asset = $release.assets | Where-Object { $_.name -like 'helm-docs_*_Windows_x86_64.tar.gz' } | Select-Object -First 1
  if (-not $asset) { if (Test-ReleaseAssetsPending $release) { return 'ignore' }; throw "No asset matching 'helm-docs_*_Windows_x86_64.tar.gz' in norwoodj/helm-docs $version" }

  @{
    Version      = $version
    URL64        = $asset.browser_download_url
    Digest64     = $asset.digest
    ReleaseNotes = "https://github.com/norwoodj/helm-docs/releases/tag/$($release.tag_name)"
  }
}

function global:au_BeforeUpdate {
  $Latest.Checksum64 = if ($Latest.Digest64 -match '^sha256:(?<sum>[0-9a-fA-F]{64})$') { $Matches['sum'].ToLower() } else { Get-RemoteChecksum $Latest.URL64 -Algorithm 'sha256' }
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(?i)(^\`$url64\s*=\s*)'.*'"      = "`${1}'$($Latest.URL64)'"
      "(?i)(^\`$checksum64\s*=\s*)'.*'" = "`${1}'$($Latest.Checksum64)'"
    }
    'helm-docs.nuspec' = @{
      '(<releaseNotes>)[^<]*(</releaseNotes>)' = "`${1}$($Latest.ReleaseNotes)`${2}"
    }
  }
}

Update-Package -ChecksumFor none -NoReadme
