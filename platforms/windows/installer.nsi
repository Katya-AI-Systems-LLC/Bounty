; NSIS Installer Script for Bug Bounty Hunter

!include "MUI2.nsh"

; Installer Information
Name "Bug Bounty Hunter"
OutFile "BugBountyHunter-Setup.exe"
InstallDir "$PROGRAMFILES\BugBountyHunter"
RequestExecutionLevel admin

; Interface Settings
!define MUI_ABORTWARNING
!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"

; Pages
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_WELCOME
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

; Languages
!insertmacro MUI_LANGUAGE "English"

; Installer Sections
Section "MainSection" SEC01
    SetOutPath "$INSTDIR"
    File /r "build\Release\*"

    ; Create shortcuts
    CreateDirectory "$SMPROGRAMS\Bug Bounty Hunter"
    CreateShortcut "$SMPROGRAMS\Bug Bounty Hunter\Bug Bounty Hunter.lnk" "$INSTDIR\BugBountyHunter.exe"
    CreateShortcut "$DESKTOP\Bug Bounty Hunter.lnk" "$INSTDIR\BugBountyHunter.exe"

    ; Registry
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\BugBountyHunter" "DisplayName" "Bug Bounty Hunter"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\BugBountyHunter" "UninstallString" "$INSTDIR\uninstall.exe"
SectionEnd

; Uninstaller
Section "Uninstall"
    Delete "$INSTDIR\*.*"
    RMDir /r "$INSTDIR"
    Delete "$SMPROGRAMS\Bug Bounty Hunter\*.*"
    RMDir "$SMPROGRAMS\Bug Bounty Hunter"
    Delete "$DESKTOP\Bug Bounty Hunter.lnk"
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\BugBountyHunter"
SectionEnd

