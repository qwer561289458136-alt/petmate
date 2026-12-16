# Re-creates files that were uploaded only once because another file had exactly the same content.
# Unzip every petmate_*.zip into this folder first (so pc\ and pi\ are here), then run:
#   powershell -ExecutionPolicy Bypass -File .\restore_same_files.ps1
Set-Location -LiteralPath $PSScriptRoot
$made = 0; $missing = 0
foreach ($line in [IO.File]::ReadAllLines((Join-Path $PSScriptRoot 'same_files.tsv'), [Text.Encoding]::UTF8)) {
    $dup, $kept = $line -split "`t", 2
    $src = [IO.Path]::Combine($PSScriptRoot, $kept.Replace('/', '\'))
    $dst = [IO.Path]::Combine($PSScriptRoot, $dup.Replace('/', '\'))
    if ([IO.File]::Exists($dst)) { continue }
    if (-not [IO.File]::Exists($src)) { $missing++; continue }
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($dst))
    [IO.File]::Copy($src, $dst)
    $made++
}
Write-Host "re-created: $made   source not found: $missing"
