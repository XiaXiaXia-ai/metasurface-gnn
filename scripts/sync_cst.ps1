# Snapshot the working tree (D:\DSHNESS\GNN) into this repo's cst/ folder.
# ASCII only: Windows PowerShell 5.1 mis-parses UTF-8 without BOM.
# Usage: powershell -ExecutionPolicy Bypass -File .\scripts\sync_cst.ps1
$ErrorActionPreference = 'Stop'
$src = 'D:\DSHNESS\GNN'
$dst = Join-Path (Split-Path $PSScriptRoot -Parent) 'cst'


# 2026-12-17: D:\DSHNESS\GNN became a junction to this repo (same directory).
# In that case there is nothing to snapshot -- and copying the repo into its
# own cst/ would only pollute it.
$repoRoot = Split-Path $PSScriptRoot -Parent
if ((Get-Item $src -Force).Target -contains $repoRoot) {
    Write-Output 'workspace is the repo root (junction): nothing to snapshot'
    exit 0
}
if (-not (Test-Path $src)) { throw "source not found: $src" }
New-Item -ItemType Directory -Force -Path $dst | Out-Null

$files = Get-ChildItem $src -File | Where-Object { $_.Extension -in '.py', '.md', '.docx', '.pptx' }
foreach ($f in $files) { Copy-Item $f.FullName (Join-Path $dst $f.Name) -Force }

# every fig*/ subdirectory (fig, fig_paper, ...)
Get-ChildItem $src -Directory -Filter 'fig*' | ForEach-Object {
    $sub = Join-Path $dst $_.Name
    New-Item -ItemType Directory -Force -Path $sub | Out-Null
    Get-ChildItem $_.FullName -File | Where-Object { $_.Extension -in '.png', '.jpg', '.jpeg' } |
        ForEach-Object { Copy-Item $_.FullName (Join-Path $sub $_.Name) -Force }
}

# demo_out/ (figures, metrics, logs; binaries stay out)
if (Test-Path (Join-Path $src 'demo_out')) {
    $dd = Join-Path $dst 'demo_out'
    New-Item -ItemType Directory -Force -Path $dd | Out-Null
    Get-ChildItem (Join-Path $src 'demo_out') -File |
        Where-Object { $_.Extension -in '.png', '.csv', '.json', '.txt' } |
        ForEach-Object { Copy-Item $_.FullName (Join-Path $dd $_.Name) -Force }
    if (Test-Path (Join-Path $src 'demo_out\eval')) {
        New-Item -ItemType Directory -Force -Path (Join-Path $dd 'eval') | Out-Null
        Get-ChildItem (Join-Path $src 'demo_out\eval') -File |
            ForEach-Object { Copy-Item $_.FullName (Join-Path $dd ('eval\' + $_.Name)) -Force }
    }
}

"synced {0} top-level files -> {1}" -f $files.Count, $dst

# top-level figures (skip scratch files that start with an underscore)
Get-ChildItem $src -File | Where-Object { $_.Extension -in '.png', '.jpg' -and -not $_.Name.StartsWith('_') } |
    ForEach-Object { Copy-Item $_.FullName (Join-Path $dst $_.Name) -Force }

# code bundles: any top-level *_bundle directory (py/md only, no CST output)
Get-ChildItem $src -Directory -Filter '*_bundle' | ForEach-Object {
    $sub = Join-Path $dst $_.Name
    New-Item -ItemType Directory -Force -Path $sub | Out-Null
    Get-ChildItem $_.FullName -Recurse -File | Where-Object {
        $_.Extension -in '.py', '.md' -and $_.FullName -notmatch '__pycache__'
    } | ForEach-Object {
        $rel = $_.FullName.Substring($_.Directory.Parent.FullName.Length + 1)
        $target = Join-Path $dst $rel
        New-Item -ItemType Directory -Force -Path (Split-Path $target -Parent) | Out-Null
        Copy-Item $_.FullName $target -Force
    }
}