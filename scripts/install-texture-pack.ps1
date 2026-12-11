# Installs a texture pack made for Citra or Azahar for Mario & Luigi: Dream Team into Zakuro's mods folder.
# No texture pack comes with this repo: bring your own.
#   powershell -ExecutionPolicy Bypass -File scripts\install-texture-pack.ps1 "C:\path\to\pack.zip" [title id]
# The zip should hold the PNGs, or a folder of them (it is unpacked into mods\<title id>\textures).
param(
    [Parameter(Mandatory = $true)][string]$Zip,
    [string]$TitleId = '00040000000D9000'
)
$dest = Join-Path $env:APPDATA "zakuro\mods\$TitleId\textures"
New-Item -ItemType Directory -Force $dest | Out-Null
Write-Output "Unpacking to $dest ..."
& tar.exe -xf $Zip -C $dest
# a pack zipped inside a folder named after the title id is moved up a level
$nested = Join-Path $dest $TitleId
if (Test-Path $nested) {
    Get-ChildItem $nested | Move-Item -Destination $dest -Force
    Remove-Item $nested -Recurse -Force
}
Write-Output ("Pictures installed: " + (Get-ChildItem $dest -Filter *.png -Recurse | Measure-Object).Count)
