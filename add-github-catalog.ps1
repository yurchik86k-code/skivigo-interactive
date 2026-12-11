$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$path = Join-Path $root 'index.html'
$link = 'mcp/github-permissions-playground.html'
if (-not (Test-Path (Join-Path $root $link))) { throw 'Simulator file missing' }
$html = [IO.File]::ReadAllText($path)
if ($html.Contains($link)) { Write-Host 'Catalog entry already exists'; return }
$anchor = '</section><footer>'
if ([regex]::Matches($html,[regex]::Escape($anchor)).Count -ne 1) { throw 'Catalog layout changed: add link manually' }
$entry = '<a class="item" style="margin-top:16px" href="mcp/github-permissions-playground.html"><strong>GitHub API &amp; Permissions Playground</strong><span>Урок 6.4 · GitHub API, минимальные полномочия и обработка отказов.</span><span class="muted">Без API-ключа · Учебная симуляция</span></a>'
[IO.File]::WriteAllText($path,$html.Replace($anchor,$entry + $anchor),[Text.UTF8Encoding]::new($false))
Write-Host 'Catalog entry added'
