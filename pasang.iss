[Setup]
AppId=hairift.TheLastReceiver
AppName=The Last Receiver
AppVersion=2.0.0
AppPublisher=hairift
AppPublisherURL=https://github.com/hairift/The-Last-Receiver
DefaultDirName={localappdata}\Programs\The Last Receiver
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=build
OutputBaseFilename=The-Last-Receiver-2.0.0-Setup
SetupIconFile=seni\ikon.ico
UninstallDisplayIcon={app}\TheLastReceiver.exe
WizardStyle=modern
Compression=lzma2/fast
SolidCompression=yes
[Files]
Source: "build\TheLastReceiver.exe"; DestDir: "{app}"
Source: "build\TheLastReceiver.pck"; DestDir: "{app}"
Source: "build\Panduan.txt"; DestDir: "{app}"
Source: "build\Lisensi\*"; DestDir: "{app}\Lisensi"; Flags: recursesubdirs
[Icons]
Name: "{userprograms}\The Last Receiver"; Filename: "{app}\TheLastReceiver.exe"
[Run]
Filename: "{app}\TheLastReceiver.exe"; Description: "Mainkan The Last Receiver"; Flags: nowait postinstall skipifsilent

