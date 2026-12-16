# Joins split zip pieces (name.zip.001, name.zip.002, ...) back into name.zip, then checks SHA-256.
# Run it in the folder that holds the pieces:
#   powershell -ExecutionPolicy Bypass -File .\join_parts.ps1
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
foreach ($first in Get-ChildItem -Filter '*.zip.001') {
    $name = $first.Name.Substring(0, $first.Name.Length - 4)
    $pieces = Get-ChildItem -Filter "$name.*" | Where-Object { $_.Name -match '\.\d{3}$' } | Sort-Object Name
    $out = [IO.File]::Create((Join-Path $PSScriptRoot $name))
    try {
        foreach ($p in $pieces) {
            $in = [IO.File]::OpenRead($p.FullName)
            try { $in.CopyTo($out) } finally { $in.Close() }
        }
    } finally { $out.Close() }
    Write-Host "$name <- $($pieces.Count) pieces"
}
if (Test-Path 'split_zips.sha256') {
    foreach ($line in Get-Content 'split_zips.sha256') {
        $hash, $file = $line -split '\s+', 2
        if (-not (Test-Path $file)) { continue }
        $ok = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower() -eq $hash
        Write-Host ('{0}: {1}' -f $file, $(if ($ok) { 'OK' } else { 'MISMATCH - download the pieces again' }))
    }
}
