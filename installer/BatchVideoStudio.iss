#ifndef AppVersion
  #define AppVersion "2.0.1"
#endif
#ifndef SourceDir
  #define SourceDir "..\artifacts\publish"
#endif
#ifndef OutputDir
  #define OutputDir "..\artifacts"
#endif

[Setup]
AppId={{A47B6C0B-36F0-4F85-A3F5-95A0B8E5D71C}
AppName=Batch Video Studio
AppVersion={#AppVersion}
AppPublisher=Batch Video Studio
DefaultDirName={autopf}\Batch Video Studio
DefaultGroupName=Batch Video Studio
DisableProgramGroupPage=yes
OutputDir={#OutputDir}
OutputBaseFilename=BatchVideoStudio-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
UninstallDisplayIcon={app}\BatchVideoStudio.exe

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Batch Video Studio"; Filename: "{app}\BatchVideoStudio.exe"
Name: "{autodesktop}\Batch Video Studio"; Filename: "{app}\BatchVideoStudio.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\BatchVideoStudio.exe"; Description: "Launch Batch Video Studio"; Flags: nowait postinstall skipifsilent
