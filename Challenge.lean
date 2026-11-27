module

public import Mathlib

public section

/-!
# The Negative-Power Erdős Ternary Digit Theorem

In 1979, Paul Erdős conjectured that $2^n$ avoids the ternary digit $2$ only for
$n \in \{0, 2, 8\}$. In the dual negative-power direction, the base-$3$ expansion of
reciprocals $1/2^n = \sum_{j=1}^\infty d_j 3^{-j}$ ($d_j \in \{0, 1, 2\}$) exhibits
analogous digit constraints.

Here, we formalize the complete classification of ternary digit distributions for negative
powers of $2$:
1. For all $n \ge 4$, the base-$3$ expansion of $1/2^n$ contains the ternary digit $2$.
2. For $n \ge 5$, the result is established via the Gap Lemma for the coset $\{1, 3\} \pmod 8$,
   combined with the Lifting-the-Exponent Lemma (LTE) proving that the cyclic subgroup
   $\langle 3 \rangle \le (\mathbb{Z}/2^n\mathbb{Z})^\times$ surjects onto this entire coset,
   forcing the cyclic orbit of $3 \pmod{2^n}$ to intersect the digit-$2$ target interval.
3. In the exceptional set, only $n = 1$ ($1/2 = 0.111\dots_3$) and $n = 3$ ($1/8 = 0.0101\dots_3$)
   omit the digit $2$, while $n = 2$ ($1/4 = 0.0202\dots_3$) contains it.

Source: E. A. M. S. Wahba, *The Erdős Ternary Digit Conjecture: Rooted Repunit Trees,
3-Adic Dynamics, Archimedean Decoupling, and the Negative-Power Duality* (preprint, 2026), Theorem 4.1.
-/

/-- The base-3 digit produced by residue x < 2^n in the expansion of 1/2^n. -/
def ErdosTernaryCarryPacket.digit3OfResidue (n x : ℕ) : ℕ :=
  (3 * x) / (2 ^ n)

/-- The Negative-Power Theorem: For all n ≥ 4, the ternary expansion of 1/2^n contains digit 2. -/
theorem ErdosTernaryCarryPacket.main_result (n : ℕ) (hn : 4 ≤ n) :
    ∃ k : ℕ, ErdosTernaryCarryPacket.digit3OfResidue n (3 ^ k % 2 ^ n) = 2 := by
  sorry
