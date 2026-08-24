$ErrorActionPreference = 'Stop'
$ToolkitRoot = Split-Path -Parent $PSScriptRoot
$testProject = Join-Path $ToolkitRoot 'test-project'
Write-Host "Agent Toolkit: $ToolkitRoot"
foreach ($command in @('node','npm','npx','git')) { if (-not (Get-Command $command -ErrorAction SilentlyContinue)) { throw "Required command not found: $command" } }
$tasteNames = @('design-taste-frontend','image-to-code','redesign-existing-projects')
$tasteMissing = $tasteNames | Where-Object { -not (Test-Path (Join-Path $env:USERPROFILE ".agents\skills\$_\SKILL.md")) }
if ($tasteMissing) { npx --yes skills add https://github.com/tasteskill/tasteskill --skill design-taste-frontend image-to-code redesign-existing-projects --global --agent codex cline --copy --yes }
if (-not (Test-Path (Join-Path $env:USERPROFILE '.agents\skills\web-design-guidelines\SKILL.md'))) { npx --yes skills add https://github.com/vercel-labs/agent-skills --skill web-design-guidelines --global --agent codex cline --copy --yes }
$awesomeSource = Join-Path $ToolkitRoot 'sources\awesome-design-md'
if (-not (Test-Path $awesomeSource)) { New-Item -ItemType Directory (Split-Path $awesomeSource) -Force | Out-Null; git clone --depth 1 https://github.com/VoltAgent/awesome-design-md.git $awesomeSource }
Push-Location $testProject
try {
  if (-not (Test-Path -LiteralPath (Join-Path $testProject 'node_modules\@playwright\test'))) { npm install }
  npx playwright install chromium
} finally { Pop-Location }
& (Join-Path $PSScriptRoot 'sync.ps1')
& (Join-Path $PSScriptRoot 'verify.ps1')
