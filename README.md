# Erdős Problem 503: Blokhuis's $\binom{n+2}{2}$ Upper Bound for Isosceles Sets in $\mathbb{R}^n$ (1984) in Lean 4

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of **Aart Blokhuis's Theorem (1984)** for Erdős Problem 503:

> **Theorems (`Erdos503.erdos_503_finite_and_upper_bound`, `Erdos503.erdos_503.variants.upper_bound`).**
> For every $n \in \mathbb{N}$ and every isosceles subset $A \subseteq \mathbb{R}^n$ (nonempty, with every three distinct points determining an isosceles triangle), $A$ is **finite** and satisfies
> $$|A| \le \binom{n + 2}{2}.$$

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Set.Triplewise`, `IsIsosceles`, `Set.IsIsosceles`, and `Erdos503.erdos_503.variants.upper_bound` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/ErdosProblems/503.lean), and pairs it with `Erdos503.erdos_503_finite_and_upper_bound` explicitly proving `A.Finite ∧ A.ncard ≤ (n + 2).choose 2` (so the bound does not rely on `Set.ncard = 0` for infinite sets).

## Proof Architecture (`Erdos503Blokhuis/Proof.lean`, 352 lines)

1. **Quadratic-Moment Two-Distance Bounds (`twoDistAt`):** Maps weight vectors $w : \iota \to \mathbb{R}$ to degree-$\le 2$ moments in $\operatorname{Sym}^2(\operatorname{Option}(\operatorname{Fin} n)) \to \mathbb{R}$ (dimension $\binom{n+2}{2}$). Symmetrizing the quadratic kernel $H_{ij} + H_{ji} = (\|p_i - p_j\|^2 - a^2)(\|p_i - p_j\|^2 - b^2) = a^2 b^2 \delta_{ij}$ proves injectivity, giving $|\iota| \le \binom{n+2}{2}$; on a sphere of positive radius $r > 0$, the trace identity $\sum w_i \|p_i\|^2 = r^2 \sum w_i$ forbids surjectivity, tightening the bound to $|\iota| + 1 \le \binom{n+2}{2}$.
2. **Gallai Homogeneous-Block Lemma (`no_three`, `gallai`):** Proves by induction on cardinality that in a rainbow-triangle-free symmetric edge coloring, no three distinct colors can simultaneously span the vertex set; hence either the set has at most two distances or a non-spanning color class yields a proper homogeneous block $B$ ($2 \le |B| < |\iota|$) whose distances to every external vertex $k \notin B$ are constant on $B$.
3. **Orthogonal Cospherical Splitting (`block_sphere`, `rank_split`, `rank_drop`, `combine`, `bound`):** A homogeneous block $B$ lies on a positive-radius sphere inside its direction subspace $V_B$, and $V_B \perp V_{B^c}$ so $\dim V_B + \dim V_{B^c} \le \dim E$; if the whole set is cospherical, $\dim V_B < \dim E$. Combining the inductive spherical bound on $B$ and Euclidean bound on $B^c$ via $\binom{d+2}{2} + \binom{e+2}{2} + de = \binom{d+e+2}{2} + 1$ completes both bounds simultaneously.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- A. Blokhuis, *Few-distance sets*, CWI Tract **7**, Centrum voor Wiskunde en Informatica, Amsterdam, 1984.
- T. Gallai, *Transitiv orientierbare Graphen*, Acta Math. Acad. Sci. Hungar. **18** (1967), 25–66, https://doi.org/10.1007/BF02020961.
- Erdős Problems, Problem 503, https://www.erdosproblems.com/503.

## License

Apache-2.0 (see `LICENSE`).
