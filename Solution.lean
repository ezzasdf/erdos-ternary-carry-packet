module

public import Mathlib

public section

/-!
# Proof of the carry-packet obstruction

`Solution.lean` restates the Challenge declaration with the completed proof.
Comparator checks that the statement matches the Challenge and that the proof
uses only `propext`, `Quot.sound` and `Classical.choice`.
-/

private lemma pow3_mod8 (s : ℕ) : 3 ^ s % 8 = 1 ∨ 3 ^ s % 8 = 3 := by
  induction s with
  | zero => left; rfl
  | succ s ih =>
    rcases ih with h | h
    · right
      rw [pow_succ, Nat.mul_mod, h]
    · left
      rw [pow_succ, Nat.mul_mod, h]

private lemma add_one_mod8 (s : ℕ) : (1 + 3 ^ s) % 8 = 2 ∨ (1 + 3 ^ s) % 8 = 4 := by
  rcases pow3_mod8 s with h | h
  · left
    rw [Nat.add_mod, h]
  · right
    rw [Nat.add_mod, h]

private lemma add_one_mod8_ne_zero (s : ℕ) : (1 + 3 ^ s) % 8 ≠ 0 := by
  rcases add_one_mod8 s with h | h <;> rw [h] <;> decide

private lemma pow2_mod8_of_ge_three {k : ℕ} (hk : 3 ≤ k) : 2 ^ k % 8 = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = 3 + m := Nat.exists_eq_add_of_le hk
  have h : 2 ^ (3 + m) = 2 ^ m * 8 := by
    rw [pow_add]
    ring
  rw [h]
  exact Nat.dvd_iff_mod_eq_zero.mp (dvd_mul_left 8 (2 ^ m))

/-- For `s ≥ 2`, `1 + 3 ^ s` is not a power of `2`. -/
theorem ErdosTernaryCarryPacket.main_result (s k : ℕ) (hs : 2 ≤ s) :
    1 + 3 ^ s ≠ 2 ^ k := by
  intro h
  by_cases hk : 3 ≤ k
  · have hmod : (1 + 3 ^ s) % 8 = 0 := by rw [h, pow2_mod8_of_ge_three hk]
    exact add_one_mod8_ne_zero s hmod
  · have hlt : k < 3 := by omega
    have h2k : 2 ^ k ≤ 4 := by
      interval_cases k <;> decide
    have hs10 : 10 ≤ 1 + 3 ^ s := by
      have h9 : 3 ^ 2 ≤ 3 ^ s := Nat.pow_le_pow_right (by decide) hs
      omega
    omega
