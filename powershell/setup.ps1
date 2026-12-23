# Setup steps for Windows, run by the bootstrap task in mise.windows.toml.
# Runs in Windows PowerShell 5.1, because PowerShell 7 may not be on PATH yet.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

# Load profile.ps1 from the PowerShell 7 profile. Documents may be redirected
# to OneDrive, so [dotfiles] cannot name this path.
$profileDir = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'PowerShell'
$profilePath = Join-Path $profileDir 'profile.ps1'
$line = ". '$(Join-Path $PSScriptRoot 'profile.ps1')'"
New-Item -ItemType Directory -Force -Path $profileDir | Out-Null
if (-not (Test-Path $profilePath) -or -not (Select-String -Path $profilePath -SimpleMatch $line -Quiet)) {
  Add-Content -Path $profilePath -Value $line
  Write-Host "added profile.ps1 to $profilePath"
}

# Link each skill into ~/.claude/skills, which also holds others
$skills = Join-Path $HOME '.claude/skills'
New-Item -ItemType Directory -Force -Path $skills | Out-Null
foreach ($skill in Get-ChildItem -Directory (Join-Path $root 'agents/skills')) {
  if (-not (Test-Path (Join-Path $skill.FullName 'SKILL.md'))) { continue }
  $link = Join-Path $skills $skill.Name
  $item = Get-Item -LiteralPath $link -ErrorAction SilentlyContinue
  if (-not $item) {
    # junctions need no Developer Mode
    New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
  } elseif (-not $item.LinkType) {
    Write-Warning "skip ${link}: a real directory exists"
  }
}
