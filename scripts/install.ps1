[CmdletBinding()]
param([switch]$SkipBrowser)

$ErrorActionPreference = 'Stop'
$ToolkitRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$testProject = Join-Path $ToolkitRoot 'test-project'
Write-Host "Agent Toolkit: $ToolkitRoot"
foreach($command in @('git','node','npm','npx')) { if(-not(Get-Command $command -ErrorAction SilentlyContinue)){throw "Required command not found: $command"} }
if(-not(Test-Path (Join-Path $ToolkitRoot '.git'))){throw 'Run install from a cloned agent-toolkit repository.'}
foreach($dir in @('rules','skills','scripts','test-project')){if(-not(Test-Path (Join-Path $ToolkitRoot $dir))){New-Item -ItemType Directory (Join-Path $ToolkitRoot $dir) | Out-Null}}
Push-Location $testProject
try {
  if(-not(Test-Path (Join-Path $testProject 'node_modules\@playwright\test'))){npm ci}
  if(-not $SkipBrowser){npx playwright install chromium}
} finally { Pop-Location }
& (Join-Path $PSScriptRoot 'sync.ps1') -NoPull
if($LASTEXITCODE -ne 0){throw 'Synchronization failed.'}
Write-Host 'Installation complete.' -ForegroundColor Green
