/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Set.Card

@[expose] public section

/-!
# Erdős Problem 503: Blokhuis's Upper Bound for Isosceles Sets in ℝⁿ (1984)

A subset $A \subseteq \mathbb{R}^n$ is *isosceles* if $A$ is nonempty and every three distinct
points of $A$ determine an isosceles triangle (at least two of their three pairwise distances are
equal). Blokhuis (1984) proved that every isosceles set $A \subseteq \mathbb{R}^n$ has cardinality
at most $\binom{n + 2}{2}$.

This file reproduces `Set.Triplewise`, `IsIsosceles`, `Set.IsIsosceles`, and
`Erdos503.erdos_503.variants.upper_bound` verbatim in namespace and type from
`google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/503.lean`,
`FormalConjecturesForMathlib/Geometry/2d.lean`, and
`FormalConjecturesForMathlib/Data/Set/Triplewise.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- A. Blokhuis, *Few-distance sets*, CWI Tract **7**, Centrum voor Wiskunde en Informatica,
  Amsterdam, 1984, iv+70 pp.
- T. Gallai, *Transitiv orientierbare Graphen*, Acta Math. Acad. Sci. Hungar. **18** (1967),
  25–66, https://doi.org/10.1007/BF02020961.
- Erdős Problems, Problem 503, https://www.erdosproblems.com/503.
-/

namespace Set

/-- The ternary relation `r` holds triplewise on the set `s` if `r x y z` for all *distinct*
`x y z ∈ s`. -/
protected def Triplewise {α : Type*} (s : Set α) (r : α → α → α → Prop) : Prop :=
  ∀ ⦃x⦄, x ∈ s → ∀ ⦃y⦄, y ∈ s → ∀ ⦃z⦄, z ∈ s → x ≠ y → y ≠ z → x ≠ z → r x y z

end Set

def IsIsosceles {α : Type*} [Dist α] (p q r : α) : Prop :=
  dist p q = dist q r ∨ dist q r = dist r p ∨ dist r p = dist p q

nonrec def Set.IsIsosceles {α : Type} [Dist α] (A : Set α) :=
  Nonempty A ∧ A.Triplewise (IsIsosceles · · ·)

scoped[EuclideanGeometry] notation "ℝ^" n:arg => EuclideanSpace ℝ (Fin n)

namespace Erdos503

open scoped EuclideanGeometry

/--
The best upper bound known in general is due to Blokhius [Bl84] who showed that
$$
|A| \leq \binom{n + 2}{2}
$$

[Bl84] Blokhuis, A., Few-distance sets. (1984), iv+70.
-/
theorem erdos_503.variants.upper_bound (n : ℕ) :
    ∀ m ∈ {(A.ncard) | (A : Set (ℝ^n)) (hA : A.IsIsosceles)}, m ≤ (n + 2).choose 2 := by
  sorry

/-- Strengthened companion statement establishing finiteness alongside the cardinality bound,
ruling out the vacuous `Set.ncard = 0` branch for infinite sets. -/
theorem erdos_503_finite_and_upper_bound (n : ℕ) (A : Set (ℝ^n)) (hA : A.IsIsosceles) :
    A.Finite ∧ A.ncard ≤ (n + 2).choose 2 := by
  sorry

end Erdos503
