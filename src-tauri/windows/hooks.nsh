; Startup + gemini-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Gemini" '"$INSTDIR\Gemini.exe"'
  WriteRegStr HKCU "Software\Classes\gemini-windows" "" "URL:Gemini"
  WriteRegStr HKCU "Software\Classes\gemini-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\gemini-windows\shell\open\command" "" '"$INSTDIR\Gemini.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Gemini"
  DeleteRegKey HKCU "Software\Classes\gemini-windows"
!macroend
