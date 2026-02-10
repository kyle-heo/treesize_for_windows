@echo off
chcp 65001 >nul
set "targetDir=."
if not "%~1"=="" set "targetDir=%~1"
set "targetDir=%targetDir:'=''%"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$inputPath = '%targetDir%'; " ^
 "if (-not (Test-Path -LiteralPath $inputPath)) { Write-Error ('Path not found: ' + $inputPath); exit }; " ^
 "$root = (Resolve-Path -LiteralPath $inputPath).Path; " ^
 "Write-Host ('[TreeSize CMD] Analyzing: ' + $root) -ForegroundColor Green; " ^
 "$dirs = Get-ChildItem -LiteralPath $root -Directory; " ^
 "if (-not $dirs) { Write-Warning 'No subdirectories found'; exit }; " ^
 "$results = foreach ($d in $dirs) { " ^
 "  $size = (Get-ChildItem -LiteralPath $d.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum; " ^
 "  if ($null -eq $size) { $size = 0 }; " ^
 "  [PSCustomObject]@{Name=$d.Name; Size=$size} " ^
 "}; " ^
 "$sorted = $results | Sort-Object Size -Descending; " ^
 "$max = ($sorted | Select-Object -First 1).Size; " ^
 "if ($max -eq 0) { $max = 1 }; " ^
 "$width = 30; " ^
 "foreach ($item in $sorted) { " ^
 "  $ratio = $item.Size / $max; " ^
 "  $len = [math]::Round($ratio * $width); " ^
 "  $bar = '█' * $len; " ^
 "  $pad = ' ' * ($width - $len); " ^
 "  $sizeStr = if ($item.Size -ge 1GB) { '{0,8:N2} GB' -f ($item.Size / 1GB) } " ^
 "             elseif ($item.Size -ge 1MB) { '{0,8:N2} MB' -f ($item.Size / 1MB) } " ^
 "             elseif ($item.Size -ge 1KB) { '{0,8:N2} KB' -f ($item.Size / 1KB) } " ^
 "             else { '{0,8} B ' -f $item.Size }; " ^
 "  $color = if ($ratio -gt 0.7) { 'Red' } elseif ($ratio -gt 0.3) { 'Yellow' } else { 'Green' }; " ^
 "  Write-Host ('{0,-25} {1}  ' -f $item.Name, $sizeStr) -NoNewline; " ^
 "  Write-Host ('[{0}{1}]' -f $bar, $pad) -ForegroundColor $color " ^
 "}"
