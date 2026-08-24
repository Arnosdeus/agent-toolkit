$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$expected = @('design-taste-frontend','image-to-code','redesign-existing-projects','web-design-guidelines','playwright','task-skill','security-review','frontend-review','backend-review','accessibility-review','performance-review','dependency-review','git-review')
foreach ($name in $expected) {
  $file = Join-Path (Join-Path (Join-Path $root 'skills') $name) 'SKILL.md'
  if (-not (Test-Path $file)) { throw "Missing skill: $name" }
  $content = Get-Content $file -Raw
  if ($content.Length -lt 40 -or $content -notmatch '(?m)^---\s*\r?\n' -or $content -notmatch '(?m)^name:\s*\S+') { throw "Invalid skill metadata: $name" }
}
foreach ($file in Get-ChildItem (Join-Path $root 'scripts') -Filter '*.ps1') {
  $tokens=$null; $errors=$null
  [System.Management.Automation.Language.Parser]::ParseFile($file.FullName,[ref]$tokens,[ref]$errors) | Out-Null
  if ($errors.Count) { throw "Invalid PowerShell: $($file.Name)" }
}
$tracked = git -C $root ls-files
$machinePaths = @([Environment]::GetFolderPath('UserProfile'), $env:USERPROFILE, $env:HOME) |
  Where-Object { $_ } |
  Sort-Object -Unique
foreach ($path in $tracked) {
  $content = Get-Content (Join-Path $root $path) -Raw -ErrorAction SilentlyContinue
  foreach ($machinePath in $machinePaths) {
    if ($content -like "*$machinePath*") { throw "Machine-specific path found: $path" }
  }
}
Write-Host 'Toolkit tests passed.' -ForegroundColor Green
