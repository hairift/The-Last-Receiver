param(
    [string]$Godot = 'godot',
    [string]$Rcedit = 'rcedit',
    [string]$Iscc = 'ISCC'
)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force build/Lisensi/seni | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
Copy-Item LICENSE,KREDIT.md build/Lisensi
Copy-Item seni/*.txt build/Lisensi/seni

Copy-Item Panduan.txt build
& $Godot --headless --import --verbose
if ($LASTEXITCODE) {throw "Impor gagal"}
& $Godot --headless --export-release Windows build/TheLastReceiver.exe
if ($LASTEXITCODE) {throw "Ekspor gagal"}
& $Rcedit build/TheLastReceiver.exe --set-icon seni/ikon.ico --set-version-string ProductName "The Last Receiver" --set-version-string FileDescription "The Last Receiver" --set-version-string CompanyName hairift --set-file-version 2.0.0.0 --set-product-version 2.0.0.0
if ($LASTEXITCODE) {throw "Pemasangan ikon gagal"}
& $Iscc /Q pasang.iss
if ($LASTEXITCODE) {throw "Pembuatan installer gagal"}
Compress-Archive -Path build/TheLastReceiver.exe,build/TheLastReceiver.pck,build/Lisensi,build/Panduan.txt -DestinationPath build/The-Last-Receiver-2.0.0-Portable.zip -Force
Get-FileHash build/*Setup.exe,build/*Portable.zip -Algorithm SHA256 | ForEach-Object {
    "$($_.Hash)  $([IO.Path]::GetFileName($_.Path))"
} | Set-Content -Encoding ascii build/SHA256SUMS.txt

