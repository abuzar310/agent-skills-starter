# Install Agent Skills Starter into your Claude Code / Cursor skills folder.
# Usage:
#   ./scripts/install.ps1                          # every skill
#   ./scripts/install.ps1 -Categories video,seo    # only these categories
#   ./scripts/install.ps1 -Dest "$HOME/.claude/skills"
param(
  [string[]]$Categories = @(),
  [string]$Dest = ".claude/skills"
)
$src = Join-Path (Split-Path $PSScriptRoot -Parent) "skills"
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
if ($Categories.Count -eq 0) { $Categories = Get-ChildItem -Directory $src | Select-Object -ExpandProperty Name }
$count = 0
foreach ($c in $Categories) {
  $cdir = Join-Path $src $c
  if (-not (Test-Path $cdir)) { Write-Host "skip: no category '$c'"; continue }
  foreach ($skill in Get-ChildItem -Directory $cdir) {
    Copy-Item $skill.FullName -Destination $Dest -Recurse -Force
    $count++
  }
}
Write-Host "Installed $count skills into $Dest"
Write-Host "Start a new agent session to load them."
