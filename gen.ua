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
# Make an image banner-sized
Resize ← ⍉∧(⍉▽) ˜÷40_20⊸△₂ ↘¯⟜↘⊸(⊂0 ⌊÷2-⌊÷2 °⊟ △₂) ⍜°⍉↙₃
# Turn a genome into an image
Phenotype ← (
  ⤚(× ⊙≡(¤¤) ⌈) ˜∩˜⊏ Patterns Colors°⊟ # Colored Patterns ?
  /+×⊃×⋅(⍜⇌\×¬⬚0↻1)
)
MutRate    ← 0.15
LayerCount ← 6 # Number of banner layers
RandomPop ← (
  ⧻Patterns ⧻Colors gen⊂⊙(+₁LayerCount ⚂)
  ≡⊟ ≡⊂Empty↘0_1 ∩⌟(⌊×) # Start with empty
)
SwapMutate ← ⍜°⊟(∩⌞⍜⊏⇌ +1⌊×gen2⚂ -1⊸⧻)
Mutate     ← +⊃(×RandomPop⊸⧻|×¬) <MutRate gen⊙⚂⊸△ ⍥SwapMutate /+<MutRate gen⊙⚂⊂2⊸⧻
Breed      ← + ˜∩× ⟜¬⁅gen⊙⚂ ⊸△
Fitness    ← ≡₃(/+♭)⌵⧋- ≡₂Phenotype
Grade      ← ⍏Fitness
Best       ← ⊏⤚(↘¯÷2⊸⧻Grade)
# Get the next generation
# ? Population TargetImage
NextGen ← (
  ⊏⤚(⊂⊃(↘¯+⊙(÷2⊸⧻)|↙¯) 4 Grade) # Keep best and some bad
  ⊂⟜(Mutate Breed˙∩°⍆)          # Breed and mutate
)

# Attempt to generate a banner from an image
# ? GenerationCount Image
Generate ← ▽₂5 Phenotype⊢Best ⊸⍥NextGen⊙(RandomPop64 Resize)

# Make a gif that iterates toward an image
# Gif Target ? GenerationCount Image
ProgGif ← (
  ⊙(RandomPop64 Resize)
  ≡⌟(Phenotype⊢Best) ⊸⊸⍥(⊃⊸NextGen∘)
  ∩≡₃(▽₂5)
)

# Make a gif that iterates toward a word
# Gif Target ? GenerationCount Image
WordProgGif ← (
  # Experimental!
  ⊙≡(Resize ⍜°⍉↙₃ ≡₀▽3 layout 40)
  wait⊸≡pool(
    ⊙(RandomPop 64)
    ≡⌟(Phenotype⊢Best) ⊸⍥(⊃⊸NextGen∘)
  )
  ⊓(≡/≡⊂ ⤸1_0_2|/≡⊂)
  ∩≡₃(▽₂5)
)

┌─╴test
  Generate 200 Resize ◌°img &frab "example.png"
  gif 20 ProgGif 100 Lena
  gif 20 WordProgGif 100 "Uiua"
└─╴
