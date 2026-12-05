# Seoul Dev AMD — build standalone HLSL examples (no game files).
# SPDX-License-Identifier: GPL-3.0-or-later
param(
    [string]$DxcPath = "",
    [string]$OutputDirectory = ""
)
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root "shaders\PolarisGeometry.hlsl"
if (-not $DxcPath) {
    $found = Get-Command dxc.exe -ErrorAction SilentlyContinue
    if ($null -eq $found) {
        throw "DXC not found. Install the Windows SDK or pass -DxcPath path\to\dxc.exe."
    }
    $DxcPath = $found.Source
}
if (-not (Test-Path -LiteralPath $DxcPath -PathType Leaf)) {
    throw "DXC executable not found at $DxcPath"
}
if (-not $OutputDirectory) {
    $OutputDirectory = Join-Path $root "build\shaders"
}
New-Item -Path $OutputDirectory -ItemType Directory -Force | Out-Null
$targets = @(
    @{ Entry = "CSGenerate"; Profile = "cs_6_6" },
    @{ Entry = "VSDirect"; Profile = "vs_6_6" },
    @{ Entry = "VSGenerated"; Profile = "vs_6_6" },
    @{ Entry = "PSColor"; Profile = "ps_6_6" }
)
foreach ($target in $targets) {
    $file = Join-Path $OutputDirectory ("{0}.dxil" -f $target.Entry)
    & $DxcPath -T $target.Profile -E $target.Entry -Fo $file $source
    if ($LASTEXITCODE -ne 0) {
        throw "DXC failed while compiling $($target.Entry)"
    }
    Write-Host "Compiled $($target.Entry) -> $file"
}
Write-Host "Four entry points compiled. D3D12 rasterization/runtime integration is NOT included."
