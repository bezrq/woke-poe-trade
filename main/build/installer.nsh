# woke: picked up by electron-builder from build/ on its own.

# An update keeps the old shortcuts but never makes a missing one again, so a
# Start menu shortcut lost once (and the pin that hangs off it) stays gone for
# good. Put it back, with the same app id the app runs under (main.ts).
!macro customInstall
  !ifndef DO_NOT_CREATE_START_MENU_SHORTCUT
    ${ifNot} ${FileExists} "$newStartMenuLink"
      CreateShortCut "$newStartMenuLink" "$appExe" "" "$appExe" 0 "" "" "${APP_DESCRIPTION}"
      ClearErrors
      WinShell::SetLnkAUMI "$newStartMenuLink" "${APP_ID}"
    ${endIf}
  !endif
!macroend
