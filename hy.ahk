#Requires AutoHotkey v2.0

; 禁用 CapsLock 默认的开关灯切换逻辑，防止作为组合键时闪烁
SetCapsLockState "AlwaysOff"

; ==============================================================================
; 1. 剪贴板功能 (使用系统通用复制粘贴快捷键)
; ==============================================================================

; CapsLock + C -> Ctrl + Insert (复制)
CapsLock & c:: Send "^{Insert}"

; CapsLock + V -> Shift + Insert (粘贴)
CapsLock & v:: Send "+{Insert}"

; ==============================================================================
; 2. Vim 风格导航键 (H/J/K/L)
; 注：{Blind} 允许组合 Shift 选中文字，或组合 Ctrl 跨词移动
; ==============================================================================

; CapsLock + H -> 左箭头
CapsLock & h:: Send "{Blind}{Left}"

; CapsLock & L -> 右箭头
CapsLock & l:: Send "{Blind}{Right}"

; CapsLock & J -> 下箭头
CapsLock & j:: Send "{Blind}{Down}"

; CapsLock & K -> 上箭头
CapsLock & k:: Send "{Blind}{Up}"

; CapsLock + I -> Home (行首)
CapsLock & i:: Send "{Blind}{Home}"

; CapsLock + O -> End (行尾)
CapsLock & o:: Send "{Blind}{End}"

; ==============================================================================
; 3. PrintScreen 短按 Insert，长按保留截图键
; ==============================================================================

; 短按 PrintScreen -> Insert；按住超过 300ms -> PrintScreen
$PrintScreen::
{
    if KeyWait("PrintScreen", "T0.3")
        Send "{Insert}"
    else
    {
        Send "{PrintScreen}"
        KeyWait "PrintScreen"
    }
}

; ==============================================================================
; 4. 辅助功能：保留大小写切换
; ==============================================================================

; 单独短按 CapsLock 切换大小写状态
CapsLock::
{
    if GetKeyState("CapsLock", "T")
        SetCapsLockState "AlwaysOff"
    else
        SetCapsLockState "AlwaysOn"
}
