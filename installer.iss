[Setup]
AppName=nihingolab
AppVersion=1.0
DefaultDirName={autopf}\nihingolab
DefaultGroupName=nihingolab
OutputDir=build\installer
OutputBaseFilename=nihingolab_setup
SetupIconFile=windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\nihingolab.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64

[Tasks]
Name: desktopicon; Description: Utwórz skrót na pulpicie; GroupDescription: Skróty:

[Files]
Source: build\windows\x64\runner\Release\*; DestDir: {app}; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: {group}\nihingolab; Filename: {app}\nihingolab.exe
Name: {autodesktop}\nihingolab; Filename: {app}\nihingolab.exe; Tasks: desktopicon

[Run]
Filename: {app}\nihingolab.exe; Description: Uruchom nihingolab; Flags: nowait postinstall skipifsilent
