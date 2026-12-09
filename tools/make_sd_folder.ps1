# prototype-nx (2026-11-28): the folder to copy to the Switch's SD card, as the NRO expects it:
#   <Out>\switch\prototype-nx\renut.nro
#   <Out>\switch\prototype-nx\prototype.toml      (the player's options; the NRO writes it again if deleted)
#   <Out>\switch\prototype-nx\game_root\...       (the extracted disc, as app/assets on the PC)
# The game's files are hard links to the disc folder (same volume: no second 6.7 GB on the PC); copied to the SD they
# are ordinary files. Nothing here goes into git (out/ is ignored; the game data never leaves the PC but to the SD).
#   powershell -ExecutionPolicy Bypass -File tools\make_sd_folder.ps1 [-Build switch] [-Out out\sd_prototype]
param([string]$Build = "switch", [string]$Out = "out\sd_prototype", [string]$Game = "")
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
if (-not $Game) {
    $assets = Get-Item (Join-Path $root "app\assets")
    $Game = if ($assets.Target) { [string]$assets.Target } else { $assets.FullName }
}
$nro = Join-Path $root "app\out\$Build\renut.nro"
if (-not (Test-Path $nro)) { throw "No NRO at ${nro}: build it first (tools\build_switch.bat)" }
$dest = Join-Path $root "$Out\switch\prototype-nx"
New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item $nro (Join-Path $dest "renut.nro") -Force
Copy-Item (Join-Path $root "app\prototype_switch.toml") (Join-Path $dest "prototype.toml") -Force
$gameRoot = Join-Path $dest "game_root"
$linked = 0; $copied = 0
Get-ChildItem $Game -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($Game.TrimEnd('\').Length + 1)
    $target = Join-Path $gameRoot $rel
    New-Item -ItemType Directory -Force (Split-Path -Parent $target) | Out-Null
    if (Test-Path $target) { return }
    try { New-Item -ItemType HardLink -Path $target -Target $_.FullName | Out-Null; $linked++ }
    catch { Copy-Item $_.FullName $target; $copied++ }
}
$files = Get-ChildItem (Join-Path $root $Out) -Recurse -File
"{0}: {1} files, {2:N2} GB (game files: {3} linked, {4} copied)" -f (Join-Path $root $Out), $files.Count,
    (($files | Measure-Object Length -Sum).Sum / 1GB), $linked, $copied
