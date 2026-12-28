$ErrorActionPreference = 'Stop'

# Only Mimik's own install folder, never a process that merely shares the name
Get-Process -ErrorAction SilentlyContinue |
  Where-Object { $_.Path -and $_.Path -like "$env:ProgramFiles\Mimik\*" } |
  Stop-Process -Force -ErrorAction SilentlyContinue
