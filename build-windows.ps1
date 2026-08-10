$ErrorActionPreference = "Stop"

$bash = "C:\msys64\usr\bin\bash.exe"
if (-not (Test-Path -LiteralPath $bash)) {
    throw "MSYS2 was not found at C:\msys64. Install it from https://www.msys2.org/"
}

$env:USB_UPDATER_REPO = (Get-Location).Path

& $bash -lc @'
set -e
pacman -S --needed --noconfirm mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-cmake mingw-w64-ucrt-x86_64-ninja mingw-w64-ucrt-x86_64-libusb
export PATH=/ucrt64/bin:$PATH
repo="$(cygpath -u "$USB_UPDATER_REPO")"
cmake -S "$repo" -B "$repo/build/windows-x64" -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build "$repo/build/windows-x64"
cmake --install "$repo/build/windows-x64" --prefix "$repo/dist/windows-x64"
cp /ucrt64/bin/libusb-1.0.dll "$repo/dist/windows-x64/"
'@

Write-Host "Windows package: dist\windows-x64"
