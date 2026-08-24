[CmdletBinding()]
param([switch]$NoPull, [switch]$NoUpstream)

$ErrorActionPreference = 'Stop'
$ToolkitRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Skills = Join-Path $ToolkitRoot 'skills'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
function Ensure-Directory($Path) { if (-not (Test-Path -LiteralPath $Path)) { New-Item -ItemType Directory -Path $Path -Force | Out-Null } }
function Require-Path($Path, $Label) { if (-not (Test-Path -LiteralPath $Path)) { throw "$Label missing: $Path" } }
function Manifest($Path) { Get-ChildItem $Path -Recurse -File | ForEach-Object { "$($_.FullName.Substring($Path.Length).TrimStart('\\'))`t$((Get-FileHash $_.FullName).Hash)" } | Sort-Object }
function Refresh-FromGlobal($Name) {
  $source=Join-Path $env:USERPROFILE ".agents\skills\$Name"; $target=Join-Path $Skills $Name
  if (-not (Test-Path $source)) { throw "upstream skill unavailable: $Name" }
  if (-not (Test-Path $target)) { Copy-Item $source $target -Recurse -Force; return }
  if (((Manifest $source) -join "`n") -ne ((Manifest $target) -join "`n")) {
    $backup=Join-Path $ToolkitRoot ".backups\upstream-$Name-$stamp"; Ensure-Directory (Split-Path $backup)
    Copy-Item $target $backup -Recurse -Force; Remove-Item $target -Recurse -Force; Copy-Item $source $target -Recurse -Force
    Write-Host "Updated $Name; backup: $backup"
  }
}
function Link-Skill($Base, $Name) {
  $target=Join-Path $Base $Name; $source=Join-Path $Skills $Name; Ensure-Directory $Base
  if (Test-Path $target) {
    $item=Get-Item $target -Force
    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -and ($item.Target -contains (Get-Item $source).FullName)) { return }
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { Remove-Item $target -Recurse -Force }
    else { Move-Item $target "$target.backup-$stamp"; Write-Host "Preserved existing integration: $target" }
  }
  New-Item -ItemType Junction -Path $target -Target (Get-Item $source).FullName | Out-Null
}

Require-Path (Join-Path $ToolkitRoot '.git') '.git'
$dirty=@(git -C $ToolkitRoot status --porcelain)
if ($dirty.Count) { Write-Warning 'Toolkit has local changes; skipping pull to avoid overwriting them.' }
elseif (-not $NoPull) {
  git -C $ToolkitRoot fetch origin
  $branch=git -C $ToolkitRoot branch --show-current
  if ($branch -eq 'main' -and (git -C $ToolkitRoot rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>$null) -eq 'origin/main') { git -C $ToolkitRoot pull --ff-only origin main }
}
if (-not $NoUpstream) {
  & npx --yes skills add https://github.com/tasteskill/tasteskill --skill design-taste-frontend image-to-code redesign-existing-projects --global --agent codex cline --copy --yes
  if ($LASTEXITCODE -ne 0) { throw 'TasteSkill update failed' }
  & npx --yes skills add https://github.com/vercel-labs/agent-skills --skill web-design-guidelines --global --agent codex cline --copy --yes
  if ($LASTEXITCODE -ne 0) { throw 'Vercel skill update failed' }
}
foreach($n in @('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines')) { Refresh-FromGlobal $n }
foreach($base in @((Join-Path $env:USERPROFILE '.codex\skills'),(Join-Path $env:USERPROFILE '.cline\skills'))) { foreach($n in (Get-ChildItem $Skills -Directory).Name) { Link-Skill $base $n } }
$canonical=Join-Path $ToolkitRoot 'AGENTS.md'
$codexAgents=Join-Path $env:USERPROFILE '.codex\AGENTS.md'; Ensure-Directory (Split-Path $codexAgents); if(-not(Test-Path $codexAgents)){New-Item -ItemType HardLink -Path $codexAgents -Target $canonical | Out-Null}
$clineAgents=Join-Path $env:USERPROFILE 'Documents\Cline\Rules\agent-toolkit.md'; Ensure-Directory (Split-Path $clineAgents); if(-not(Test-Path $clineAgents)){New-Item -ItemType HardLink -Path $clineAgents -Target $canonical | Out-Null}
& (Join-Path $PSScriptRoot 'verify.ps1')
if ($LASTEXITCODE -ne 0) { throw 'verification failed after synchronization' }
Write-Host "Synchronization complete: $ToolkitRoot" -ForegroundColor Green
