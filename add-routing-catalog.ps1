$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$path = Join-Path $root 'index.html'
$link = 'mcp/multi-tool-routing-playground.html'
if (-not (Test-Path (Join-Path $root $link))) { throw 'Simulator file missing' }
$html = [IO.File]::ReadAllText($path)
if ($html.Contains($link)) { Write-Host 'Catalog entry already exists'; return }
$anchor = '</section><footer>'
if ([regex]::Matches($html,[regex]::Escape($anchor)).Count -ne 1) { throw 'Catalog layout changed: add link manually' }
$entry = '<a class="item" style="margin-top:16px" href="mcp/multi-tool-routing-playground.html"><strong>Multi-Tool Routing Playground</strong><span>Урок 6.5 · Discovery, Allowlist и маршрутизация инструментов.</span><span class="muted">Без API-ключа · Учебная симуляция</span></a>'
[IO.File]::WriteAllText($path,$html.Replace($anchor,$entry + $anchor),[Text.UTF8Encoding]::new($false))
Write-Host 'Catalog entry added'
