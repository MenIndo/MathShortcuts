# MathShortcuts

**MathShortcuts** is a program that uses **AutoHotkey v2.0** that lets you turn regular keyboard-symbols into math-symbols (e.g., `^2` into `²`, etc.) to efficiently do math on softwares that don't support fancy math equations.

---

## Available Shortcuts

In the current version, there are **28 available shortcuts** including:

| # | Shortcut | Symbol | # | Shortcut | Symbol |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `+-` | `±` | 15 | `epsilon` | `∈` |
| 2 | `*x` | `×` | 16 | `sigma` | `Σ` |
| 3 | `*d` | `⋅` | 17 | `mu` | `μ` |
| 4 | `:-` | `÷` | 18 | `real` | `ℝ` |
| 5 | `->` | `→` | 19 | `integer` | `ℤ` |
| 6 | `<-` | `←` | 20 | `rational` | `ℚ` |
| 7 | `sqrt` | `√` | 21 | `infinity` | `∞` |
| 8 | `cbrt` | `∛` | 22 | `!=` | `≠` |
| 9 | `deg` | `°` | 23 | `~=` | `≅` |
| 10 | `ang` | `∠` | 24 | `approx` | `≈` |
| 11 | `delta` | `Δ` | 25 | `<=` | `≤` |
| 12 | `pi` | `π` | 26 | `>=` | `≥` |
| 13 | `theta` | `θ` | 27 | `perpendicular` | `⊥` |
| 14 | `alpha` | `α` | 28 | `parallel` | `∥` |

---

## Other Features

There are also several other seperate features, including:

### 1. Superscript and subscript shortcuts
E.g., `^123` into `¹²³` instantly, without needing to write `^1`, `^2`, and `^3` seperately. This also includes an **auto-cancel feature** when pressing user presses `backspace`.

> **Note:** Since unicode has a limited amount of subscripts and superscripts, a feature has been implemented to automatically turn a characters that doesn't have a superscript/subscript version into its original character when user attempts to make a superscript/subscript of it.

Superscripts and subscripts that are available include:

<details>
<summary><b>a. Superscripts (67 available)</b></summary>
<br>

| # | Input | Output | # | Input | Output | # | Input | Output | # | Input | Output |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `0` | `⁰` | 18 | `h` | `ʰ` | 35 | `y` | `ʸ` | 52 | `P` | `ᴾ` |
| 2 | `1` | `¹` | 19 | `i` | `ⁱ` | 36 | `z` | `ᶻ` | 53 | `Q` | `ꟴ` |
| 3 | `2` | `²` | 20 | `j` | `ʲ` | 37 | `A` | `ᴬ` | 54 | `R` | `ᴿ` |
| 4 | `3` | `³` | 21 | `k` | `ᵏ` | 38 | `B` | `ᴮ` | 55 | `T` | `ᵀ` |
| 5 | `4` | `⁴` | 22 | `l` | `ˡ` | 39 | `C` | `ꟲ` | 56 | `U` | `ᵁ` |
| 6 | `5` | `⁵` | 23 | `m` | `ᵐ` | 40 | `D` | `ᴰ` | 57 | `V` | `ⱽ` |
| 7 | `6` | `⁶` | 24 | `n` | `ⁿ` | 41 | `E` | `ᴱ` | 58 | `W` | `ᵂ` |
| 8 | `7` | `⁷` | 25 | `o` | `ᵒ` | 42 | `F` | `ꟳ` | 59 | `X` | `ᵡ` |
| 9 | `8` | `⁸` | 26 | `p` | `ᵖ` | 43 | `G` | `ᴳ` | 60 | `Y` | `𐞲` |
| 10 | `9` | `⁹` | 27 | `q` | `𐞥` | 44 | `H` | `ᴴ` | 61 | `Z` | `ᙆ` |
| 11 | `a` | `ᵃ` | 28 | `r` | `ʳ` | 45 | `I` | `ᴵ` | 62 | `+` | `⁺` |
| 12 | `b` | `ᵇ` | 29 | `s` | `ˢ` | 46 | `J` | `ᴶ` | 63 | `-` | `⁻` |
| 13 | `c` | `ᶜ` | 30 | `t` | `ᵗ` | 47 | `K` | `ᴷ` | 64 | `=` | `⁼` |
| 14 | `d` | `ᵈ` | 31 | `u` | `ᵘ` | 48 | `L` | `ᴸ` | 65 | `(` | `⁽` |
| 15 | `e` | `ᵉ` | 32 | `v` | `ᵛ` | 49 | `M` | `ᴹ` | 66 | `)` | `⁾` |
| 16 | `f` | `ᶠ` | 33 | `w` | `ʷ` | 50 | `N` | `ᴺ` | 67 | `/` | `ᐟ` |
| 17 | `g` | `ᵍ` | 34 | `x` | `ˣ` | 51 | `O` | `ᴼ` | | | |

</details>

<details>
<summary><b>b. Subscripts (32 available)</b></summary>
<br>

| # | Input | Output | # | Input | Output | # | Input | Output | # | Input | Output |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `0` | `₀` | 9 | `8` | `₈` | 17 | `l` | `ₗ` | 25 | `u` | `ᵤ` |
| 2 | `1` | `₁` | 10 | `9` | `₉` | 18 | `m` | `ₘ` | 26 | `v` | `ᵥ` |
| 3 | `2` | `₂` | 11 | `a` | `ₐ` | 19 | `n` | `ₙ` | 27 | `x` | `ₓ` |
| 4 | `3` | `₃` | 12 | `e` | `ₑ` | 20 | `o` | `ₒ` | 28 | `+` | `₊` |
| 5 | `4` | `₄` | 13 | `h` | `ₕ` | 21 | `p` | `ₚ` | 29 | `-` | `₋` |
| 6 | `5` | `₅` | 14 | `i` | `ᵢ` | 22 | `r` | `ᵣ` | 30 | `=` | `₌` |
| 7 | `6` | `₆` | 15 | `j` | `ⱼ` | 23 | `s` | `ₛ` | 31 | `(` | `₍` |
| 8 | `7` | `₇` | 16 | `k` | `ₖ` | 24 | `t` | `ₜ` | 32 | `)` | `₎` |

</details>

---

### 2. Quick hotkey suspension
Basically, this allows turning MathShortcuts on/off easily using the shortcut `` ` + Esc `` so that typos don't occur. (e.g., `multiple` accidentally typed as `μltiple`)
