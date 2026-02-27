Colors ← ≡(÷256⊥256⋕₁₆)[
  "F9FFFE"
  "F9801D"
  "C74EBD"
  "3AB3DA"
  "FED83D"
  "80C71F"
  "F38BAA"
  "474F52"
  "9D9D97"
  "169C9C"
  "8932B8"
  "3C44AA"
  "835432"
  "5E7C16"
  "1D1D21"
]
ColorNames ← {
  "white"
  "orange"
  "magenta"
  "light_blue"
  "yellow"
  "lime"
  "pink"
  "gray"
  "light_gray"
  "cyan"
  "purple"
  "blue"
  "brown"
  "green"
  "red"
  "black"
}
Empty    ← ⨂&fld "patterns" □"patterns\\empty.png"
Load     ← ⍜×⁅1 ¬÷3/+↘¯1°⍉◌°img &frab $"patterns/_.png"
Patterns ← ≡◇Load ⍚(°$"patterns\\_.png") &fld "patterns"
Resize   ← ↙40_20 ⍉∧(⍉▽) ˜÷40_20⊸△₂ ↘¯⟜↘⊸(⊂0 ⌊÷2-⌊÷2 °⊟ △₂)
Make ← (
  ⤚(× ⊙≡(¤¤) ⌈) ˜∩˜⊏ Patterns Colors°⊟ # Colored Patterns ?
  /+×⊃×⋅(⍜⇌\×¬⬚0↻1)
)
MutRate    ← 0.1
LayerCount ← 6
RandomPop ← (
  ⧻Patterns ⧻Colors gen⊂⊙(+₁LayerCount ⚂)
  ≡⊟ ≡⊂Empty↘0_1 ∩⌟(⌊×)
)
SwapMutate ← ⍜°⊟(∩⌞⍜⊏⇌ +1⌊×gen2⚂ -1⊸⧻)
Mutate     ← +⊃(×RandomPop⊸⧻|×¬) <MutRate gen⊙⚂⊸△ ⍥SwapMutate /+<MutRate gen⊙⚂⊂2⊸⧻
Breed      ← + ˜∩× ⟜¬⁅gen⊙⚂ ⊸△
Fitness    ← ≡₃(/+♭)⌵⧋- ≡₂Make
Grade      ← ⍏Fitness
Best       ← ⊏⤚(↘¯÷2⊸⧻Grade)
NextGen ← (
  ⊏⤚(⊂⊃(↘¯+⊙(÷2⊸⧻)|↙¯) 4 Grade) # Keep best and some bad
  ⊂⟜(Mutate Breed˙∩°⍆)          # Breed and mutate
)

Input ← ⤙▽₂5 Resize ⍜°⍉↙₃

# Input ◌°img &frab "example.png"
# Input Lena
# Input ⌝↘¯⟜⌝↘ 150 ×⍜°⍉°⊂⌟ Logo
# # ≡¤⍥(⊃⊙∘(/↧Fitness) ⊸NextGen)
# # ⊃(≡₂(▽₂5Make)|Fitness⊢) ⊸Best⊸⍥NextGen

# Experimental!
≡(Resize ⍜°⍉↙₃ ≡₀▽3 layout 40) "Minecraft"
wait⊸≡pool(
  RandomPop 64
  300
  ≡⌟(Make⊢Best) ⊸⍥(⊃⊸NextGen∘)
)
⊓(≡/≡⊂ ⤸1_0_2|/≡⊂)
∩≡₃(▽₂5)
gif20
