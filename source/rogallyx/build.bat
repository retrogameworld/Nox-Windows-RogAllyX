@echo off
rem Builds noxcore.exe from this source folder (NoX Core with the ROG Ally X changes).
rem Needs Visual Studio 2022 with "Desktop development with C++" (CMake and Ninja come with it).
rem The first build downloads NoX Core's pinned libraries (SDL3, zstd, Luau and others: see BUILDING.txt).
setlocal
set "SRC=%~dp0.."

for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VS=%%i"
if not defined VS (echo Visual Studio 2022 with C++ not found. & exit /b 1)
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1

cd /d "%SRC%" || exit /b 1
cmake --preset msvc-release -DNOX_BUILD_VIDEOTOOLS=OFF -DNOXSDL_HD_VIDEO=OFF || exit /b 1
cmake --build --preset msvc-release --target noxsdl || exit /b 1
echo Built: %SRC%\build\msvc-release\noxsdl\noxcore.exe
