$ErrorActionPreference = "Stop"

$project = Join-Path $PSScriptRoot "Serene\Serene.csproj"
$sdk = Join-Path $env:USERPROFILE "Downloads\ksl_sdk\ksl_sdk-master\sdk"
$game = "D:\SteamLibrary\steamapps\common\CarX Drift Racing Online"
$key = Join-Path $game "kino\dev\serene_maykr.kmc"
$maykr = Join-Path $sdk "maykr.exe"
$mods = Join-Path $game "kino\mods"
$managed = Join-Path $game "Drift Racing Online_Data\Managed"

$candidates = @(
    "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\18\BuildTools\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\BuildTools\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files (x86)\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe",
    "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
)
$msbuild = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not (Test-Path $project)) { throw "Serene project file not found: $project" }
if (-not (Test-Path (Join-Path $sdk "API\KSL.API.dll"))) { throw "KSL.API.dll not found under $sdk" }
if (-not (Test-Path $maykr)) { throw "Maykr executable not found: $maykr" }
if (-not (Test-Path $key)) { throw "Maykr key not found: $key" }
if (-not (Test-Path (Join-Path $managed "UnityEngine.CoreModule.dll"))) { throw "UnityEngine.CoreModule.dll not found in game Managed folder." }
if (-not $msbuild) { throw "MSBuild.exe was not found in the usual Visual Studio Build Tools locations." }

Write-Host "`n=== Building native Serene KSL mod ===" -ForegroundColor Cyan
& $msbuild $project /t:Rebuild /p:Configuration=Release "/p:KslSdkPath=$sdk" "/p:GameManagedPath=$managed" /v:minimal
if ($LASTEXITCODE -ne 0) { throw "MSBuild failed with exit code $LASTEXITCODE" }

$dll = Join-Path $PSScriptRoot "Serene\bin\Release\Serene.dll"
if (-not (Test-Path $dll)) { throw "Build succeeded but Serene.dll was not found at $dll" }

Write-Host "`n=== Packaging Serene with Maykr ===" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $mods | Out-Null
& $maykr $dll -c $key -o $mods -np
if ($LASTEXITCODE -ne 0) { throw "Maykr packaging failed with exit code $LASTEXITCODE" }

Write-Host "`nBuild and packaging command completed." -ForegroundColor Green
Write-Host "Compiled DLL: $dll"
Write-Host "Package destination: $mods"
Write-Host "Check the output above for the exact packaged filename."
