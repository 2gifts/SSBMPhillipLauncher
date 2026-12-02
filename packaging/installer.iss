; Inno Setup script: the Windows installer around the PyInstaller build.
;
;   iscc /DAppVersion=1.0.0 packaging\installer.iss      (or packaging\build.ps1)
;
; Produces dist\SSBMPhillipLauncher-Setup-<version>.exe. It installs for the
; current user (no admin prompt), adds Start menu and desktop shortcuts, and
; upgrades in place: it waits for the app to close (its mutex) first. The
; player's settings and the bot's account stay in
; %LOCALAPPDATA%\SSBMPhillipLauncher; models stay in %LOCALAPPDATA%\phillip.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{BA84A7F0-E11B-4254-AE2E-57C007435B35}
AppName=SSBM Phillip Launcher
AppVersion={#AppVersion}
AppVerName=SSBM Phillip Launcher {#AppVersion}
AppPublisher=2gifts
AppPublisherURL=https://github.com/2gifts/SSBMPhillipLauncher
AppSupportURL=https://github.com/2gifts/SSBMPhillipLauncher/issues
AppMutex=SSBMPhillipLauncher
DefaultDirName={localappdata}\Programs\SSBM Phillip Launcher
DefaultGroupName=SSBM Phillip Launcher
DisableProgramGroupPage=yes
DisableDirPage=auto
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=SSBMPhillipLauncher-Setup-{#AppVersion}
SetupIconFile=..\launcher\assets\icon.ico
UninstallDisplayIcon={app}\SSBM Phillip Launcher.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Tasks]
Name: "desktopicon"; Description: "Add a desktop shortcut"; GroupDescription: "Shortcuts:"

[Files]
Source: "..\dist\SSBMPhillipLauncher\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion
Source: "..\THIRD_PARTY.md"; DestDir: "{app}"; DestName: "THIRD_PARTY.txt"; Flags: ignoreversion
Source: "..\licenses\*"; DestDir: "{app}\licenses"; Flags: ignoreversion

[InstallDelete]
; An older version's files, so that nothing stale stays beside the new ones.
Type: filesandordirs; Name: "{app}\_internal"

[Icons]
Name: "{group}\SSBM Phillip Launcher"; Filename: "{app}\SSBM Phillip Launcher.exe"
Name: "{group}\Uninstall SSBM Phillip Launcher"; Filename: "{uninstallexe}"
Name: "{userdesktop}\SSBM Phillip Launcher"; Filename: "{app}\SSBM Phillip Launcher.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\SSBM Phillip Launcher.exe"; Description: "Start SSBM Phillip Launcher"; Flags: nowait postinstall skipifsilent
