$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$path = Join-Path $root 'index.html'
if (-not (Test-Path (Join-Path $root 'mcp/sql-tool-playground.html'))) { throw 'Simulator file missing' }
$html = [IO.File]::ReadAllText($path)
$link = 'mcp/sql-tool-playground.html'
if ($html.Contains($link)) { Write-Host 'Catalog entry already exists'; return }
$anchor = '</section><footer>'
if ([regex]::Matches($html,[regex]::Escape($anchor)).Count -ne 1) { throw 'Catalog layout changed: add link manually' }
$entry = '<a class="item" style="margin-top:16px" href="mcp/sql-tool-playground.html"><strong>SQL Tool Playground</strong><span>Урок 6.1 · Исследуйте безопасный SQL-контракт, параметры и ограничения результата.</span><span class="muted">Без API-ключа · Учебная симуляция</span></a>'
$html = $html.Replace($anchor, $entry + $anchor)
[IO.File]::WriteAllText($path,$html,[Text.UTF8Encoding]::new($false))
Write-Host 'Catalog entry added'
