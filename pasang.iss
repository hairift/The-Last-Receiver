[Setup]
AppId=hairift.KamikazeFPV
AppName=Kamikaze FPV
AppVersion=1.0.0
AppPublisher=hairift
AppPublisherURL=https://github.com/hairift/Kamikaze
DefaultDirName={localappdata}\Programs\Kamikaze FPV
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=build
OutputBaseFilename=Kamikaze-FPV-1.0.0-Setup
SetupIconFile=aset\logo.ico
UninstallDisplayIcon={app}\Kamikaze.exe
WizardStyle=modern
Compression=lzma2/fast
SolidCompression=yes
[Files]
Source: "build\Kamikaze.exe"; DestDir: "{app}"
Source: "build\Kamikaze.pck"; DestDir: "{app}"
Source: "build\Panduan.txt"; DestDir: "{app}"
Source: "build\Lisensi\*"; DestDir: "{app}\Lisensi"; Flags: recursesubdirs
[Icons]
Name: "{userprograms}\Kamikaze FPV"; Filename: "{app}\Kamikaze.exe"
[Run]
Filename: "{app}\Kamikaze.exe"; Description: "Mainkan Kamikaze FPV"; Flags: nowait postinstall skipifsilent
