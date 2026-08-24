$ErrorActionPreference = 'Stop'
$ToolkitRoot = Split-Path -Parent $PSScriptRoot
$Skills = Join-Path $ToolkitRoot 'skills'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

function Ensure-Directory($Path) { if (-not (Test-Path -LiteralPath $Path)) { New-Item -ItemType Directory -Path $Path -Force | Out-Null } }
function Manifest($Path) {
  Get-ChildItem -LiteralPath $Path -Recurse -File | ForEach-Object {
    $relative = $_.FullName.Substring($Path.Length).TrimStart('\\')
    "$relative`t$((Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash)"
  } | Sort-Object
}
function Update-Upstream($Repo, $SkillsToInstall) {
  & npx --yes skills add $Repo --skill $SkillsToInstall --global --agent codex cline --copy --yes
  if ($LASTEXITCODE -ne 0) { throw "Upstream skill refresh failed: $Repo" }
}
function Refresh-Canonical($Name) {
  $source = Join-Path $env:USERPROFILE ".agents\skills\$Name"
  $target = Join-Path $Skills $Name
  if (-not (Test-Path -LiteralPath $source)) { throw "Installed upstream skill missing: $Name" }
  if (-not (Test-Path -LiteralPath $target)) { Copy-Item -LiteralPath $source -Destination $target -Recurse -Force; return }
  if ((Manifest $source) -join "`n" -ne (Manifest $target) -join "`n") {
    $backupRoot = Join-Path $ToolkitRoot ".backups\upstream-$Name-$stamp"
    Ensure-Directory (Split-Path $backupRoot)
    Copy-Item -LiteralPath $target -Destination $backupRoot -Recurse -Force
    Remove-Item -LiteralPath $target -Recurse -Force
    Copy-Item -LiteralPath $source -Destination $target -Recurse -Force
    Write-Host "Updated $Name; preserved prior copy at $backupRoot"
  }
}
function Link-Directory($Target, $Source) {
  Ensure-Directory (Split-Path -Parent $Target)
  $resolvedSource = (Get-Item -LiteralPath $Source -Force).FullName
  if (Test-Path -LiteralPath $Target) {
    $item = Get-Item -LiteralPath $Target -Force
    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -and ($item.Target -contains $resolvedSource)) { return }
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { Remove-Item -LiteralPath $Target -Recurse -Force }
    else { Move-Item -LiteralPath $Target -Destination "$Target.backup-$stamp"; Write-Host "Preserved existing $Target" }
  }
  New-Item -ItemType Junction -Path $Target -Target $resolvedSource | Out-Null
}

Update-Upstream 'https://github.com/tasteskill/tasteskill' @('design-taste-frontend','image-to-code','redesign-existing-projects')
Update-Upstream 'https://github.com/vercel-labs/agent-skills' @('web-design-guidelines')
foreach ($name in @('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines')) { Refresh-Canonical $name }

foreach ($base in @((Join-Path $env:USERPROFILE '.codex\skills'),(Join-Path $env:USERPROFILE '.cline\skills'))) {
  Ensure-Directory $base
  Get-ChildItem -LiteralPath $Skills -Directory | ForEach-Object { Link-Directory (Join-Path $base $_.Name) $_.FullName }
}

$canonicalAgents = Join-Path $ToolkitRoot 'AGENTS.md'
$clineRules = Join-Path $env:USERPROFILE 'Documents\Cline\Rules'
Ensure-Directory $clineRules
$ruleTarget = Join-Path $clineRules 'agent-toolkit.md'
if (-not (Test-Path -LiteralPath $ruleTarget)) { New-Item -ItemType HardLink -Path $ruleTarget -Target $canonicalAgents | Out-Null }
$codexAgents = Join-Path $env:USERPROFILE '.codex\AGENTS.md'
if (-not (Test-Path -LiteralPath $codexAgents)) { New-Item -ItemType HardLink -Path $codexAgents -Target $canonicalAgents | Out-Null }
$testAgents = Join-Path $ToolkitRoot 'test-project\AGENTS.md'
if (-not (Test-Path -LiteralPath $testAgents)) { New-Item -ItemType HardLink -Path $testAgents -Target $canonicalAgents | Out-Null }
Write-Host "Synchronized upstream copies and agent integrations from $ToolkitRoot"
