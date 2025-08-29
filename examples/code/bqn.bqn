# comment
MAX_COUNT ← 10
name ← "Ada"
letter ← 'a'
ratio ← 3.14e¯2
numbers ← 1‿2‿3‿4‿¯5
matrix ← 2‿3⥊↕6
nothing ← @

Square ⇐ ×˜
Average ⇐ +´÷≠
Factorial ← {𝕩≤1 ? 1 ; 𝕩×𝕊 𝕩-1}
Double ← {2×𝕩}
Add ← {𝕨+𝕩}

Process ← {
  evens ⇐ (0=2|𝕩)/𝕩
  total ⇐ +´Square¨ evens
  total > 10 ? total∾evens ;
  total
}

_twice ← {𝔽𝔽𝕩}
_choose_ ← {𝕨 𝔽 𝔾 𝕩}

Greet ⇐ { "Hello, "∾𝕩∾"!" }

•Out Greet name
•Show Process numbers
•Show (⍋numbers) ⊏ numbers
•Show +` numbers
•Show numbers ∾ 1‿2
•Show ⌽ numbers
•Show "abc" ⊐ "c"
•Show ≠ matrix
•Show ∧ numbers
{ 𝕩 = 3 ? •Out "three" ; 𝕩 } ¨ numbers
Square _twice 3
2 Add 3
⟨a, b⟩ ← ⟨1, 2⟩
