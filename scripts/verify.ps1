$ErrorActionPreference = 'Continue'
$ToolkitRoot = Split-Path -Parent $PSScriptRoot
$testProject = Join-Path $ToolkitRoot 'test-project'
function Check($Label, [scriptblock]$Action) { try { $global:LASTEXITCODE = 0; & $Action; if ($LASTEXITCODE -eq 0 -or $null -eq $LASTEXITCODE) { Write-Host "PASS`t$Label" -ForegroundColor Green } else { Write-Host "FAIL`t$Label (exit $LASTEXITCODE)" -ForegroundColor Red } } catch { Write-Host "FAIL`t$Label`: $($_.Exception.Message)" -ForegroundColor Red } }
Write-Host '=== Agent Toolkit Verification ==='
Write-Host "Toolkit`t$ToolkitRoot"
Write-Host "Node`t$(node --version 2>$null)"
Write-Host "npm`t$(npm --version 2>$null)"
Write-Host "Git`t$(git --version 2>$null)"
Write-Host "Python`t$(python --version 2>$null)"
Write-Host "Codex`t$(codex --version 2>$null | Select-Object -First 1)"
Write-Host "Cline`t$(cline --version 2>$null | Select-Object -First 1)"
Check 'Toolkit structure' { $required=@('AGENTS.md','README.md','SOURCES.md','.gitignore','rules','scripts','skills','test-project'); foreach($x in $required){if(-not (Test-Path (Join-Path $ToolkitRoot $x))) {throw "$x missing"}}; $n=@('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines','playwright','task-skill','security-review','frontend-review','backend-review','accessibility-review','performance-review','dependency-review','git-review'); foreach($x in $n){if(-not (Test-Path (Join-Path $ToolkitRoot "skills\$x\SKILL.md"))) {throw "skill $x missing"}}; foreach($x in @('install.ps1','sync.ps1','verify.ps1')){if(-not (Test-Path (Join-Path $ToolkitRoot "scripts\$x"))) {throw "script $x missing"}} }
Check 'Codex skill links' { $p=Join-Path $env:USERPROFILE '.codex\skills'; $n=@('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines','playwright','task-skill','security-review','frontend-review','backend-review','accessibility-review','performance-review','dependency-review','git-review'); foreach($x in $n){$q=Join-Path $p $x; if(-not (Test-Path (Join-Path $q 'SKILL.md'))) {throw "$x missing"}; if((Get-Item $q -Force).Target -and -not (Test-Path $q)) {throw "$x broken"}} }
Check 'Cline skill links' { $p=Join-Path $env:USERPROFILE '.cline\skills'; $n=@('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines','playwright','task-skill','security-review','frontend-review','backend-review','accessibility-review','performance-review','dependency-review','git-review'); foreach($x in $n){$q=Join-Path $p $x; if(-not (Test-Path (Join-Path $q 'SKILL.md'))) {throw "$x missing"}; if((Get-Item $q -Force).Target -and -not (Test-Path $q)) {throw "$x broken"}} }
Check 'Cline global rule' { if (-not (Test-Path (Join-Path $env:USERPROFILE 'Documents\Cline\Rules\agent-toolkit.md'))) { throw 'rule missing' } }
Check 'No publish-risk files' { $bad=Get-ChildItem $ToolkitRoot -Recurse -Force -File -ErrorAction SilentlyContinue | Where-Object {$_.FullName -notmatch '\\(node_modules|sources|\.git|\.backups)\\' -and $_.Name -match '(^\.env($|\.)|\.pem$|\.key$|credentials|auth\.json|token\.json|\.log$)'}; if($bad){throw (($bad | Select-Object -ExpandProperty FullName) -join ', ')} }
Push-Location $testProject
try { Check 'Playwright CLI' { npx playwright --version }; Check 'Chromium launch and smoke test' { npx playwright test } } finally { Pop-Location }
