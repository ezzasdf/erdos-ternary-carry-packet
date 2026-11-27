module

public import ErdosTernaryCarryPacket

public section

/-!
# The carry-packet obstruction: `1 + 3^s` is never a power of two

For every `s ≥ 2` there is no `k` with `1 + 3^s = 2^k`.  Modulo `8` the powers of
`3` alternate between `1` and `3`, so `1 + 3^s` is always `2` or `4` mod `8`,
whereas `2^k ≡ 0 (mod 8)` as soon as `k ≥ 3`.  Hence `k < 3`, i.e. `2^k ≤ 4`,
but `1 + 3^s ≥ 10` for `s ≥ 2`.

The lemma is the "carry packet" obstruction used in the analysis of the Erdős
ternary digit conjecture: a carry absorbing a full packet cannot recur at
separated ternary scales.

Source: E. A. M. S. Wahba, *The Erdős Ternary Digit Conjecture: Rooted Repunit
Trees, 3-Adic Dynamics, Archimedean Decoupling, and the Negative-Power Duality*
(preprint, 2026), §5.
-/

/-- For `s ≥ 2`, `1 + 3 ^ s` is not a power of `2`. -/
theorem ErdosTernaryCarryPacket.main_result (s k : ℕ) (hs : 2 ≤ s) :
    1 + 3 ^ s ≠ 2 ^ k := by
  sorry
