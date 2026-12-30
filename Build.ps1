# Puts both versions of the mod together: what they share (_Module) + their own files (Variants\<name>).
#   -Install  also copies them into the game folder (environment variable BANNERLORD_GAME_DIR)
param([switch]$Install)

$ErrorActionPreference = 'Stop'
$mod = Get-Content (Join-Path $PSScriptRoot 'mod.json') -Raw | ConvertFrom-Json
if ($mod.version -notmatch '^\d+\.\d+\.\d+\.\d+$') { throw "The version must have four numbers, like 1.5.7.0. It is '$($mod.version)'" }

$dist = Join-Path $PSScriptRoot 'dist'
if (Test-Path $dist) { Remove-Item $dist -Recurse -Force }

foreach ($variant in 'Vanilla', 'RBM') {
    $name = "Bone Bow for $variant"
    $module = Join-Path $dist $name
    New-Item -ItemType Directory -Path $module -Force | Out-Null
    Copy-Item (Join-Path $PSScriptRoot '_Module\*') $module -Recurse
    Copy-Item (Join-Path $PSScriptRoot "Variants\$variant\*") $module -Recurse -Force

    $file = Join-Path $module 'SubModule.xml'
    $text = [IO.File]::ReadAllText($file).Replace('$version$', $mod.version).Replace('$moduleurl$', $mod.url)
    [IO.File]::WriteAllText($file, $text, (New-Object Text.UTF8Encoding $false))

    # A broken file would only show up as a missing bow in the game.
    foreach ($xml in Get-ChildItem $module -Recurse -Filter *.xml) { try { $null = [xml][IO.File]::ReadAllText($xml.FullName) } catch { throw "$($xml.FullName): $($_.Exception.Message)" } }
    foreach ($needed in 'Assets\longbow_bone_c_geo.tpac', 'ModuleData\items\longbow_bone_c.xml', 'ModuleData\Languages\std_module_strings_xml.xml') {
        if (-not (Test-Path (Join-Path $module $needed))) { throw "Missing in ${name}: $needed" }
    }
    Write-Host "$name v$($mod.version)"

    if ($Install) {
        if (-not $env:BANNERLORD_GAME_DIR) { throw 'BANNERLORD_GAME_DIR is not set' }
        $target = Join-Path $env:BANNERLORD_GAME_DIR "Modules\$name"
        if (Test-Path $target) { Remove-Item $target -Recurse -Force }
        Copy-Item $module $target -Recurse
        Write-Host "  installed: $target"
    }
}
