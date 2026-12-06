# Packages the built noxcore.exe as the release zip, dist\NoxRogAllyX_Windows_v<version>.zip at the repository's top.
# Run after build.bat. Takes the Microsoft C++ runtime DLLs from Visual Studio's redistributables.
param([string]$Version = (Get-Content "$PSScriptRoot\VERSION" -Raw).Trim())
$ErrorActionPreference = 'Stop'
$src = Resolve-Path "$PSScriptRoot\.."
$repo = Resolve-Path "$src\.."
$bin = Join-Path $src 'build\msvc-release\noxsdl'
if (-not (Test-Path "$bin\noxcore.exe")) { throw "build first: $bin\noxcore.exe not found" }
$name = "NoxRogAllyX_Windows_v$Version"
$dist = Join-Path $repo 'dist'
$out = Join-Path $dist 'NoxRogAllyX'
if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory $out -Force | Out-Null

Copy-Item "$bin\noxcore.exe" $out
foreach ($d in 'fonts', 'lang', 'mods') { Copy-Item "$bin\$d" $out -Recurse }
Copy-Item "$bin\*-OFL.txt" $out
foreach ($f in 'LICENSE', 'NOTICE.txt', 'THIRD_PARTY_NOTICES.txt') { Copy-Item (Join-Path $src $f) $out }
Copy-Item (Join-Path $src 'README.txt') "$out\README-NoXCore.txt"
Copy-Item "$PSScriptRoot\README.txt" "$out\README.txt"

$vs = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -property installationPath
$crt = Get-ChildItem "$vs\VC\Redist\MSVC\*\x64\Microsoft.VC143.CRT" -Directory | Sort-Object FullName | Select-Object -Last 1
foreach ($f in 'msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll') { Copy-Item (Join-Path $crt.FullName $f) $out }

$zip = Join-Path $dist "$name.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path $out -DestinationPath $zip
"packaged: $zip ($([math]::Round((Get-Item $zip).Length / 1MB, 1)) MB)"
