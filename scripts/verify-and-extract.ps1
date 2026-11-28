[CmdletBinding()]
param(
    [string]$ArchiveDirectory = (Join-Path $PSScriptRoot '..\downloads'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\extracted')
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$manifest = Join-Path $repoRoot 'SHA256SUMS.txt'
if (-not (Test-Path -LiteralPath $manifest)) { throw "Checksum manifest not found: $manifest" }
if (-not (Test-Path -LiteralPath $ArchiveDirectory)) { throw "Archive directory not found: $ArchiveDirectory" }
$ArchiveDirectory = (Resolve-Path -LiteralPath $ArchiveDirectory).Path

$entries = Get-Content -LiteralPath $manifest | Where-Object { $_ -match '^([0-9a-fA-F]{64})\s+[* ]?(.+)$' } | ForEach-Object {
    [pscustomobject]@{ Hash = $Matches[1].ToLowerInvariant(); Name = $Matches[2].Trim() }
}
if ($entries.Count -ne 8) { throw "Expected 8 checksum entries; found $($entries.Count)." }

foreach ($entry in $entries) {
    $path = Join-Path $ArchiveDirectory $entry.Name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing release volume: $($entry.Name)" }
    $actual = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $entry.Hash) { throw "SHA-256 mismatch for $($entry.Name): expected $($entry.Hash), got $actual" }
    Write-Host "SHA-256 OK: $($entry.Name)"
}

$sevenZip = (Get-Command '7z.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).Source
if (-not $sevenZip) {
    $candidate = Join-Path $env:ProgramFiles '7-Zip\7z.exe'
    if (Test-Path -LiteralPath $candidate) { $sevenZip = $candidate }
}
if (-not $sevenZip) { throw '7-Zip was not found. Install 7-Zip, then run this script again.' }

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$zipPath = Join-Path $ArchiveDirectory 'debug.zip'
& $sevenZip x $zipPath "-o$OutputDirectory" -y
if ($LASTEXITCODE -ne 0) { throw "7-Zip extraction failed with exit code $LASTEXITCODE." }
Write-Host "Extraction complete: $OutputDirectory"
