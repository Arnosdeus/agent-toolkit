[CmdletBinding()]
param([switch]$Ci)

$ErrorActionPreference = 'Stop'
$ToolkitRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$failures = [System.Collections.Generic.List[string]]::new()
function Check($Name, [scriptblock]$Action) {
  try { & $Action; Write-Host "PASS`t$Name" -ForegroundColor Green }
  catch { $failures.Add("$Name`: $($_.Exception.Message)"); Write-Host "FAIL`t$Name`: $($_.Exception.Message)" -ForegroundColor Red }
}
function Require-Path($Path, $Label) { if (-not (Test-Path -LiteralPath $Path)) { throw "$Label missing: $Path" } }

Write-Host "=== Agent Toolkit Verification ==="
Write-Host "Toolkit`t$ToolkitRoot"
Check 'Git repository and remote' {
  Require-Path (Join-Path $ToolkitRoot '.git') '.git'
  if (-not $Ci) {
    $remote = git -C $ToolkitRoot remote get-url origin
    if ($remote.TrimEnd('/') -replace '\.git$','' -ne 'https://github.com/Arnosdeus/agent-toolkit') { throw "unexpected origin: $remote" }
    if ((git -C $ToolkitRoot branch --show-current) -ne 'main') { throw 'expected main branch' }
  }
}
Check 'Required files, directories, and version' {
  foreach ($p in @('AGENTS.md','README.md','SOURCES.md','.gitignore','VERSION','rules','skills','scripts','test-project')) { Require-Path (Join-Path $ToolkitRoot $p) $p }
  $version = (Get-Content (Join-Path $ToolkitRoot 'VERSION') -Raw).Trim()
  if ($version -notmatch '^\d+\.\d+\.\d+$') { throw "invalid VERSION: $version" }
}
$expectedSkills = @('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines','playwright','task-skill','security-review','frontend-review','backend-review','accessibility-review','performance-review','dependency-review','git-review')
Check 'Skills and Markdown' {
  $skillsRoot = Join-Path $ToolkitRoot 'skills'
  foreach ($name in $expectedSkills) { $file=Join-Path (Join-Path $skillsRoot $name) 'SKILL.md'; Require-Path $file "skill $name"; if ((Get-Item $file).Length -lt 40) { throw "skill $name is empty" }; if ((Get-Content $file -Raw) -notmatch '(?m)^---\s*\r?\n') { throw "skill $name lacks frontmatter" } }
  Get-ChildItem $ToolkitRoot -Recurse -File -Filter '*.md' | ForEach-Object { if ($_.Length -eq 0) { throw "empty Markdown: $($_.FullName)" } }
}
Check 'PowerShell syntax' {
  Get-ChildItem (Join-Path $ToolkitRoot 'scripts') -Filter '*.ps1' | ForEach-Object {
    $tokens=$null; $errors=$null; [System.Management.Automation.Language.Parser]::ParseFile($_.FullName,[ref]$tokens,[ref]$errors) | Out-Null
    if ($errors.Count) { throw "$($_.Name): $($errors[0].Message)" }
  }
}
if (-not $Ci) {
  Check 'Codex integrations' { foreach($n in $expectedSkills){Require-Path (Join-Path $env:USERPROFILE ".codex\skills\$n\SKILL.md") "Codex $n"} }
  Check 'Cline integrations' { foreach($n in $expectedSkills){Require-Path (Join-Path $env:USERPROFILE ".cline\skills\$n\SKILL.md") "Cline $n"}; Require-Path (Join-Path $env:USERPROFILE 'Documents\Cline\Rules\agent-toolkit.md') 'Cline global rule' }
}
Check 'No publish-risk files' {
  $tracked = @(git -C $ToolkitRoot ls-files)
  $bad = $tracked | Where-Object { $_ -match '(^|/)(node_modules|sources|\.backups|artifacts|test-results)(/|$)' -or $_ -match '(^|/)(\.env($|\.)|.*\.(pem|key|log|sqlite)$|.*(credentials|auth\.json|token\.json).*)' }
  if ($bad) { throw ($bad -join ', ') }
  $patterns='-----BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY-----','AKIA[0-9A-Z]{16}','ghp_[A-Za-z0-9]{20,}'
  foreach($pattern in $patterns){ if (git -C $ToolkitRoot grep -n -E -e $pattern -- ':!scripts/verify.ps1' ':!.github/workflows/validate.yml' 2>$null) { throw "secret-like pattern: $pattern" } }
}
if (-not $Ci) {
  Check 'Playwright CLI and smoke test' { Push-Location (Join-Path $ToolkitRoot 'test-project'); try { npm exec -- playwright --version; npm exec -- playwright test } finally { Pop-Location } }
} else { Check 'Playwright package metadata' { $testProject = Join-Path $ToolkitRoot 'test-project'; Require-Path (Join-Path $testProject 'package.json') 'package.json'; Require-Path (Join-Path $testProject 'package-lock.json') 'package-lock.json' } }
if ($failures.Count) {
  foreach ($failure in $failures) { Write-Output "::error title=Toolkit verifier::$failure" }
  Write-Error (($failures | ForEach-Object { "- $_" }) -join "`n")
  exit 1
}
Write-Host 'Verification complete.' -ForegroundColor Green
exit 0
