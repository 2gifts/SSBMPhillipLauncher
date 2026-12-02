# Builds the release: the PyInstaller folder, the installer and a portable zip.
#
#   powershell -ExecutionPolicy Bypass -File packaging\build.ps1
#
# Needs Python 3.12+ and Inno Setup 6 (winget install JRSoftware.InnoSetup).
# The version comes from launcher\common.py (VERSION).
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$python = Join-Path $root '.venv\Scripts\python.exe'
if (-not (Test-Path $python)) {
    py -3 -m venv .venv
    & $python -m pip install --upgrade pip
}
& $python -m pip install -r requirements.txt pyinstaller
if ($LASTEXITCODE) { throw 'pip install failed' }

$version = (& $python -c "import sys; sys.path.insert(0, 'launcher'); import common; print(common.VERSION)").Trim()
Write-Host "Building SSBM Phillip Launcher $version"

Remove-Item -Recurse -Force build, dist -ErrorAction SilentlyContinue
& $python -m PyInstaller --noconfirm packaging\launcher.spec
if ($LASTEXITCODE) { throw 'PyInstaller failed' }

$iscc = @("$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe", "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
          "$env:ProgramFiles\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { throw 'Inno Setup 6 not found: winget install JRSoftware.InnoSetup' }
& $iscc "/DAppVersion=$version" packaging\installer.iss
if ($LASTEXITCODE) { throw 'Inno Setup failed' }

# A portable zip too: extract anywhere and run SSBM Phillip Launcher.exe.
Copy-Item LICENSE dist\SSBMPhillipLauncher\LICENSE.txt
Copy-Item THIRD_PARTY.md dist\SSBMPhillipLauncher\THIRD_PARTY.txt
Copy-Item -Recurse licenses dist\SSBMPhillipLauncher\licenses
$zip = "dist\SSBMPhillipLauncher-Portable-$version.zip"
Compress-Archive -Path dist\SSBMPhillipLauncher -DestinationPath $zip -Force
Get-ChildItem dist\*.exe, dist\*.zip | ForEach-Object {
    "{0}  {1:N0} MB  sha256 {2}" -f $_.Name, ($_.Length / 1MB), (Get-FileHash $_ -Algorithm SHA256).Hash
}
