#Requires AutoHotkey v2.0
#SingleInstance Force
; Physical keys support English and Russian layouts.
<!sc01E::SendInput "^{sc01E}"    ; A: select all
<!sc02D::SendInput "^{sc02D}"    ; X: cut
<!sc02E::SendInput "^{sc02E}"    ; C: copy
<!sc02F::SendInput "^{sc02F}"    ; V: paste
<!sc02C::SendInput "^{sc02C}"    ; Z: undo
<!sc015::SendInput "^{sc015}"    ; Y: redo
<!+sc02C::SendInput "^+{sc02C}"  ; Shift+Z: alternative redo
<!sc021::SendInput "^{sc021}"    ; F: find
<!sc01F::SendInput "^{sc01F}"    ; S: save

; Left Alt + Space switches input language once per press.
<!Space::{
    SendInput "#{Space}"
    KeyWait "Space"
}
