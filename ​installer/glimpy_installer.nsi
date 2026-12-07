; --- Glimpy Windows Installer Script ---

!define APPNAME "Glimpy Mod Loader"
!define VERSION "1.0.0"
!define COMPANY "Glimpy Team"
!define MAIN_EXECUTABLE "glimpy.dll"

; Set the name of the installer executable that will be generated
Name "${APPNAME}"
OutFile "Glimpy-Installer-Windows.exe"

; Default installation folder (will try to find Steam/Geometry Dash if possible)
InstallDir "$PROGRAMFILES64\Steam\steamapps\common\Geometry Dash"

; Request application privileges for Windows Vista/7/8/10/11
RequestExecutionLevel admin

; --- Modern UI Settings ---
!include "MUI2.nsh"

!define MUI_ABORTWARNING

; Pages to display in the installer wizard
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "${NSISDIR}\Docs\Modern UI\License.txt" ; You can replace this with your own LICENSE.txt file path
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

; Uninstaller pages
!insertmacro MUI_unPAGE_WELCOME
!insertmacro MUI_unPAGE_INSTFILES
!insertmacro MUI_unPAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

; --- Installation Logic ---
Section "InstallGlimpy" SEC01
    ; Set output path to the installation directory chosen by the user
    SetOutPath "$INSTDIR"

    ; Copy the compiled Glimpy core files into the Geometry Dash directory
    ; (Assuming build output files are in your release folder)
    File "..\build\Release\glimpy.dll"
    File "..\mod.json"
    
    ; Create an uninstaller for clean removal later
    WriteUninstaller "$INSTDIR\uninstall_glimpy.exe"

    ; Write registry keys for Windows Add/Remove Programs
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Glimpy" "DisplayName" "${APPNAME}"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Glimpy" "DisplayVersion" "${VERSION}"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Glimpy" "Publisher" "${COMPANY}"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Glimpy" "UninstallString" "$INSTDIR\uninstall_glimpy.exe"
SectionEnd

; --- Uninstallation Logic ---
Section "Uninstall"
    ; Remove Glimpy files from the game folder
    Delete "$INSTDIR\glimpy.dll"
    Delete "$INSTDIR\mod.json"
    Delete "$INSTDIR\uninstall_glimpy.exe"

    ; Remove registry entries
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Glimpy"
SectionEnd
