param(
    [string]$Godot = 'godot',
    [string]$Rcedit = 'rcedit',
    [string]$Iscc = 'ISCC'
)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force build/Lisensi/aset,build/Lisensi/qr | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
Copy-Item LICENSE,KREDIT.md build/Lisensi
Copy-Item aset/*.txt build/Lisensi/aset
Copy-Item qr/LICENSE build/Lisensi/qr
Copy-Item Panduan.txt build
& $Godot --headless --import
if ($LASTEXITCODE) {throw "Impor gagal"}
& $Godot --headless --export-release Windows build/Kamikaze.exe
if ($LASTEXITCODE) {throw "Ekspor gagal"}
& $Rcedit build/Kamikaze.exe --set-icon aset/logo.ico --set-version-string ProductName "Kamikaze FPV" --set-version-string FileDescription "Kamikaze FPV" --set-version-string CompanyName hairift --set-file-version 1.0.0.0 --set-product-version 1.0.0.0
if ($LASTEXITCODE) {throw "Pemasangan ikon gagal"}
& $Iscc /Q pasang.iss
if ($LASTEXITCODE) {throw "Pembuatan installer gagal"}
Compress-Archive -Path build/Kamikaze.exe,build/Kamikaze.pck,build/Lisensi,build/Panduan.txt -DestinationPath build/Kamikaze-FPV-1.0.0-Portable.zip -Force
Get-FileHash build/*Setup.exe,build/*Portable.zip -Algorithm SHA256 | ForEach-Object {
    "$($_.Hash)  $([IO.Path]::GetFileName($_.Path))"
} | Set-Content -Encoding ascii build/SHA256SUMS.txt
