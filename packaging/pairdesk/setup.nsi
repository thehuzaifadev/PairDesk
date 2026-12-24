; PairDesk by HK SOFTWARE, 2026-12-24, GPL-3.0
Unicode true
!include "x64.nsh"
!include "LogicLib.nsh"
!addplugindir "${PLUGIN}"
!ifndef ARCH
!define ARCH "x64"
!endif
Name "PairDesk"
Caption "PairDesk   /   HK SOFTWARE"
OutFile "../../windows/dist/PairDesk-Setup-3.3.5-${ARCH}.exe"
InstallDir "$LOCALAPPDATA\Programs\PairDesk"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 32
Icon "../../windows/installer/icon.ico"
UninstallIcon "../../windows/installer/icon.ico"
BrandingText "HK SOFTWARE  |  thehuzaifa.dev"
VIProductVersion 3.3.5.0
VIAddVersionKey "ProductName" "PairDesk"
VIAddVersionKey "CompanyName" "HK SOFTWARE"
VIAddVersionKey "FileDescription" "PairDesk for Windows ${ARCH}"
VIAddVersionKey "FileVersion" "3.3.5"
VIAddVersionKey "LegalCopyright" "PairDesk by HK SOFTWARE | TwinDesk (C) 2026 inukaasith, GPL-3.0"
!define ENTRY "Software\Microsoft\Windows\CurrentVersion\Uninstall\HKSoftware.PairDesk"
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
AutoCloseWindow true
Function .onInit
!if "${ARCH}" == "arm64"
  ; GetNativeSystemInfo can report the emulated CPU to a 32-bit bootstrapper.
  ; IsWow64Process2 returns the native machine type on Windows 11 ARM.
  System::Call 'kernel32::IsWow64Process2(p -1, *i .r0, *i .r1) i.r2'
  ${If} $2 = 0
    MessageBox MB_ICONSTOP "PairDesk could not detect the native architecture." /SD IDOK
    Abort
  ${EndIf}
  IntOp $1 $1 & 0xFFFF
  ${If} $1 != 43620
    MessageBox MB_ICONSTOP "PairDesk ARM64 requires Windows on ARM." /SD IDOK
    Abort
  ${EndIf}
!else
  ${IfNot} ${RunningX64}
    MessageBox MB_ICONSTOP "PairDesk requires 64-bit Windows." /SD IDOK
    Abort
  ${EndIf}
!endif
  StrCpy $INSTDIR "$LOCALAPPDATA\Programs\PairDesk"
FunctionEnd
Section
  SetShellVarContext current
  SetOutPath "$INSTDIR"
  SetOverwrite on
  File /r "${STAGE}/*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\PairDesk.lnk" "$INSTDIR\PairDesk.exe"
  WinShell::SetLnkAUMI "$SMPROGRAMS\PairDesk.lnk" "dev.thehuzaifa.pairdesk"
  CreateShortcut "$DESKTOP\PairDesk.lnk" "$INSTDIR\PairDesk.exe"
  WinShell::SetLnkAUMI "$DESKTOP\PairDesk.lnk" "dev.thehuzaifa.pairdesk"
  WriteRegStr HKCU "${ENTRY}" "DisplayName" "PairDesk"
  WriteRegStr HKCU "${ENTRY}" "Publisher" "HK SOFTWARE"
  WriteRegStr HKCU "${ENTRY}" "DisplayVersion" "3.3.5"
  WriteRegStr HKCU "${ENTRY}" "DisplayIcon" "$INSTDIR\PairDesk.exe"
  WriteRegStr HKCU "${ENTRY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${ENTRY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${ENTRY}" "NoModify" 1
  WriteRegDWORD HKCU "${ENTRY}" "NoRepair" 1
  IfSilent done
  Exec '"$INSTDIR\PairDesk.exe"'
  done:
SectionEnd
Section "Uninstall"
  SetShellVarContext current
  StrCmp "$INSTDIR" "$LOCALAPPDATA\Programs\PairDesk" +2
  Abort
  Delete "$SMPROGRAMS\PairDesk.lnk"
  Delete "$DESKTOP\PairDesk.lnk"
  DeleteRegKey HKCU "${ENTRY}"
  DeleteRegKey HKCU "Software\Classes\*\shell\PairDesk"
  DeleteRegKey HKCU "Software\Classes\Directory\shell\PairDesk"
  DeleteRegKey HKCU "Software\Classes\Directory\Background\shell\PairDesk"
  Delete "$SENDTO\* (PairDesk).lnk"
  !include "${STAGE}/../uninstall-files.nsh"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
SectionEnd
