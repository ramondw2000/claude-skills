<#
Copies every skill in this repo into a project's .claude/skills folder (or
your user-level one), so they work as plain /name skills.

From a clone of this repo:
  ./install.ps1                       # into .claude/skills of the current folder
  ./install.ps1 -Global               # into ~/.claude/skills (every project)
  ./install.ps1 -Target C:/path/proj  # into that project
  ./install.ps1 -Force                # overwrite skills that already exist

Without cloning (run inside the project folder):
  & ([scriptblock]::Create((irm https://raw.githubusercontent.com/ramondw2000/claude-skills/main/install.ps1)))
  & ([scriptblock]::Create((irm https://raw.githubusercontent.com/ramondw2000/claude-skills/main/install.ps1))) -Global

If PowerShell blocks the script: powershell -ExecutionPolicy Bypass -File ./install.ps1
#>
param([switch]$Global, [switch]$Force, [string]$Target)

$ErrorActionPreference = 'Stop'

if ($Global) { $dest = Join-Path $HOME '.claude/skills' }
elseif ($Target) { $dest = Join-Path $Target '.claude/skills' }
else { $dest = Join-Path (Get-Location) '.claude/skills' }

# Use the skills next to this script, or download the repo when run via irm.
$tmp = $null
$src = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'skills' } else { $null }
if (-not $src -or -not (Test-Path $src)) {
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ("claude-skills-" + [guid]::NewGuid())
    New-Item -ItemType Directory -Path $tmp | Out-Null
    $zip = Join-Path $tmp 'repo.zip'
    Invoke-WebRequest -UseBasicParsing 'https://github.com/ramondw2000/claude-skills/archive/refs/heads/main.zip' -OutFile $zip
    Expand-Archive $zip -DestinationPath $tmp
    $src = Join-Path $tmp 'claude-skills-main/skills'
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null
$installed = @(); $skipped = @()
foreach ($skill in Get-ChildItem -Directory $src) {
    if (-not (Test-Path (Join-Path $skill.FullName 'SKILL.md'))) { continue }
    $target = Join-Path $dest $skill.Name
    if (Test-Path $target) {
        if (-not $Force) { $skipped += $skill.Name; continue }
        Remove-Item -Recurse -Force $target
    }
    Copy-Item -Recurse $skill.FullName $target
    $installed += $skill.Name
}
if ($tmp) { Remove-Item -Recurse -Force $tmp }

Write-Host "Skills folder: $dest"
if ($installed) { Write-Host ("Installed: " + ($installed -join ', ')) }
if ($skipped) { Write-Host ("Skipped, already there (use -Force to overwrite): " + ($skipped -join ', ')) }
Write-Host 'Start a new Claude Code session to pick them up.'
