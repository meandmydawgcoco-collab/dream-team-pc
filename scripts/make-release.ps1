# Builds the release zip: the patched zakuro.exe, PlayDreamTeam.exe and the licenses. NO game files.
#   powershell -ExecutionPolicy Bypass -File scripts\make-release.ps1 0.1.0
param([string]$Version)
$ErrorActionPreference = 'Continue'
$repo = Split-Path -Parent $PSScriptRoot
# the version the program shows is the one in the VERSION file
$shown = (Get-Content (Join-Path $repo 'VERSION') -Raw).Trim()
if (-not $Version) { $Version = $shown }
if ($Version -ne $shown) { Write-Host "VERSION says $shown, not $Version." -ForegroundColor Red; exit 1 }
# the builder's own folders stay out of the exes (panic messages and debug info name source files)
$env:RUSTFLAGS = "--remap-path-prefix=$env:USERPROFILE=~ --remap-path-prefix=$repo=."
& (Join-Path $PSScriptRoot 'build-zakuro.ps1')
if ($LASTEXITCODE -ne 0) { exit 1 }
Push-Location (Join-Path $repo 'launcher')
cargo build --release
$built = $LASTEXITCODE
Pop-Location
if ($built -ne 0) { exit 1 }
$name = "dream-team-pc-v$Version-windows-x64"
$out = Join-Path $repo "dist\$name"
Remove-Item $out -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $out | Out-Null
Copy-Item (Join-Path $repo 'zakuro\target\release\zakuro.exe') $out
Copy-Item (Join-Path $repo 'launcher\target\release\PlayDreamTeam.exe') (Join-Path $out 'Play Dream Team.exe')
# RecompLauncher reads it from the top of the zip, next to zakuro.exe
Copy-Item (Join-Path $repo 'recomplauncher.json') $out
Copy-Item (Join-Path $repo 'LICENSE') (Join-Path $out 'LICENSE.txt')
Copy-Item (Join-Path $repo 'zakuro-patch\LICENSE-zakuro.txt') $out
Copy-Item (Join-Path $repo 'scripts\install-texture-pack.ps1') $out
Copy-Item (Join-Path $repo 'RELEASE-README.txt') (Join-Path $out 'README.txt')
Compress-Archive -Path "$out\*" -DestinationPath (Join-Path $repo "dist\$name.zip") -Force
Write-Output "Made dist\$name.zip"
