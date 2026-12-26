; Inno Setup 6 script for Home Assistant Retro TUI (80s DOS & IBM 3270)
; Invoked automatically by GitHub Actions:
;   iscc /DAppVersion=3.0.0 /DSourceExe=dist\ha-retro-tui.exe /DOutputDir=release packaging\windows_installer.iss

#ifndef AppVersion
  #define AppVersion "3.0.0"
#endif
#ifndef SourceExe
  #define SourceExe "..\dist\ha-retro-tui.exe"
#endif
#ifndef OutputDir
  #define OutputDir "..\release"
#endif

[Setup]
AppId={{8E9A3B2F-4F7C-4D2E-9A51-6B4D18E93270}
AppName=Home Assistant Retro TUI
AppVersion={#AppVersion}
AppVerName=Home Assistant Retro TUI v{#AppVersion}
AppPublisher=Sondre Hoslemo
AppPublisherURL=https://github.com/shoslemo/HomeAssistant
AppSupportURL=https://github.com/shoslemo/HomeAssistant/issues
DefaultDirName={autopf}\HA Retro TUI
DefaultGroupName=Home Assistant Retro TUI
LicenseFile=..\LICENSE
OutputDir={#OutputDir}
OutputBaseFilename=HA-Retro-TUI-v{#AppVersion}-Windows-Setup
SetupIconFile=assets\app.ico
UninstallDisplayIcon={app}\ha-retro-tui.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ChangesEnvironment=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "norwegian"; MessagesFile: "compiler:Languages\Norwegian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "addtopath"; Description: "Add 'ha-retro-tui' command to User PATH (recommended)"; GroupDescription: "Terminal Integration:"

[Files]
Source: "{#SourceExe}"; DestDir: "{app}"; DestName: "ha-retro-tui.exe"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Home Assistant Retro TUI"; Filename: "{app}\ha-retro-tui.exe"; Comment: "Home Assistant Retro 80s DOS & IBM 3270 TUI"
Name: "{group}\Uninstall Home Assistant Retro TUI"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Home Assistant Retro TUI"; Filename: "{app}\ha-retro-tui.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\ha-retro-tui.exe"; Description: "Launch Home Assistant Retro TUI"; Flags: nowait postinstall skipifsilent

[Code]
procedure EnvAddPath(Path: string);
var
  Paths: string;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths) then
    Paths := '';
  if Pos(';' + Uppercase(Path) + ';', ';' + Uppercase(Paths) + ';') > 0 then
    exit;
  if (Length(Paths) > 0) and (Paths[Length(Paths)] <> ';') then
    Paths := Paths + ';';
  Paths := Paths + Path;
  RegWriteExpandStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths);
end;

procedure EnvRemovePath(Path: string);
var
  Paths: string;
  P: Integer;
begin
  if not RegQueryStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths) then
    exit;
  P := Pos(';' + Uppercase(Path) + ';', ';' + Uppercase(Paths) + ';');
  if P = 0 then
    exit;
  Delete(Paths, P, Length(Path) + 1);
  if (Length(Paths) > 0) and (Paths[Length(Paths)] = ';') then
    Delete(Paths, Length(Paths), 1);
  RegWriteExpandStringValue(HKEY_CURRENT_USER, 'Environment', 'Path', Paths);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if (CurStep = ssPostInstall) and WizardIsTaskSelected('addtopath') then
    EnvAddPath(ExpandConstant('{app}'));
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then
    EnvRemovePath(ExpandConstant('{app}'));
end;
