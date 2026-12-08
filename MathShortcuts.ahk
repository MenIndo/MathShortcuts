#Requires AutoHotkey v2.0
#SingleInstance Force

#SuspendExempt
` & Esc:: {
    Suspend()
    if A_IsSuspended {
        SoundPlay A_ScriptDir "\Sounds\mathshortcuts_off.wav"
    } else {
        SoundPlay A_ScriptDir "\Sounds\mathshortcuts_on.wav"
    }
}
#SuspendExempt False

*`::Send("{Blind}``")

:?*:+-::±
:?*:*x::×
:?*:*d::⋅
:?*::-::÷`

:?*:->::→
:?*:<-::←

:?*:sqrt::√
:?*:cbrt::∛

:?*:deg::°
:?*:ang::∠
:?*:delta::Δ
:?*:pi::π
:?*:theta::θ

:?*:alpha::α
:?*:epsilon::∈
:?*:sigma::Σ
:?*:mu::μ

:?*:real::ℝ
:?*:integer::ℤ
:?*:rational::ℚ
:?*:infinity::∞

:?*:!=::≠

:?*:~=::≅
:?*:approx::≈
:?*:<=::≤
:?*:>=::≥

:?*:perpendicular::⊥
:?*:parallel::∥

global superscript := Map(
    "0", "⁰",
    "1", "¹", 
    "2", "²",
    "3", "³",
    "4" ,"⁴",
    "5", "⁵",
    "6", "⁶",
    "7", "⁷",
    "8", "⁸",
    "9", "⁹", 
    "a", "ᵃ",
    "b", "ᵇ",
    "c", "ᶜ",
    "d", "ᵈ",
    "e", "ᵉ",
    "f", "ᶠ",
    "g", "ᵍ",
    "h", "ʰ",
    "i", "ⁱ",
    "j", "ʲ",
    "k", "ᵏ",
    "l", "ˡ",
    "m", "ᵐ",
    "n", "ⁿ",
    "o", "ᵒ",
    "p", "ᵖ",
    "q", "𐞥",
    "r", "ʳ",
    "s", "ˢ",
    "t", "ᵗ",
    "u", "ᵘ",
    "v", "ᵛ",
    "w", "ʷ",
    "x", "ˣ",
    "y", "ʸ",
    "z", "ᶻ",
    "A", "ᴬ",
    "B", "ᴮ",
    "C", "ꟲ",
    "D", "ᴰ", 
    "E", "ᴱ",
    "F", "ꟳ",
    "G", "ᴳ",
    "H", "ᴴ",
    "I", "ᴵ",
    "J", "ᴶ",
    "K", "ᴷ",
    "L", "ᴸ",
    "M", "ᴹ",
    "N", "ᴺ",
    "O", "ᴼ",
    "P", "ᴾ",
    "Q", "ꟴ",
    "R", "ᴿ",
    "T", "ᵀ",
    "U", "ᵁ",
    "V", "ⱽ",
    "W", "ᵂ",
    "X", "ᵡ",
    "Y", "𐞲",
    "Z", "ᙆ",
    "+", "⁺",
    "-", "⁻",
    "=", "⁼",
    "(", "⁽",
    ")", "⁾",
    "/", "ᐟ")

global subscript := Map(
    "0", "₀",
    "1", "₁", 
    "2", "₂",
    "3", "₃",
    "4", "₄",
    "5", "₅",
    "6", "₆",
    "7", "₇",
    "8", "₈",
    "9", "₉", 
    "a", "ₐ",
    "e", "ₑ",
    "h", "ₕ",
    "i", "ᵢ",
    "j", "ⱼ",
    "k", "ₖ",
    "l", "ₗ",
    "m", "ₘ",
    "n", "ₙ",
    "o", "ₒ",
    "p", "ₚ",
    "r", "ᵣ",
    "s", "ₛ",
    "t", "ₜ",
    "u", "ᵤ",
    "v", "ᵥ",
    "x", "ₓ",
    "+", "₊",
    "-", "₋",
    "=", "₌",
    "(", "₍",
    ")", "₎",)

~^::HandleScript("^", superscript)
~_::HandleScript("_", subscript)

HandleScript(triggerChar, charMap) {
    ih := InputHook("V", "{Space}{Backspace}")
    ih.Start()
    ih.Wait()
    
    if (ih.EndKey = "Backspace") {
        return
    }
    
    backspaces := StrLen(ih.Input) + 2
    Send("{Backspace " backspaces "}")
    
    output := ""
    inFallback := false
    
    Loop Parse, ih.Input {
        if charMap.Has(A_LoopField) {
            output .= charMap[A_LoopField]
            inFallback := false
        } else {
            if !inFallback {
                output .= triggerChar
                inFallback := true
            }
            output .= A_LoopField
        }
    }
    
    SendText(output)
}
