# lean-foam-cluster-optimization

[![Lean](https://github.com/richardsondx/lean-foam-cluster-optimization/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-foam-cluster-optimization/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Foams and pair potential clusters in Lean. The library builds the recorded problem-level layer of the two packing problems the landed packing libraries name as not stated: the Lennard-Jones pair value is recorded as 4 * eps * ((sig / r)^12 - (sig / r)^6), the Morse pair value as D * (1 - m)^2, the recorded cluster pair sum as k * u, and the recorded foam cell area as A * s^2. It proves the Lennard-Jones value vanishes at r = sig, doubles in the well depth, and is additive in the well depth, the Morse value vanishes at the equilibrium factor, is positive away from it, and doubles in the depth, the pair sum positivity and additivity, the cell area positivity and factor 4 growth, and the comparison of the two recorded foam area values, Weaire-Phelan 5288 / 1000 below Kelvin 5306 / 1000 at unit cell volume. It states the Kelvin foam class and the Lennard-Jones and Morse cluster minimum energy class as recorded schema forms with named parameters. No foam partition, no cluster configuration, and no optimality result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: pair value algebra, pair sum algebra, and cell area algebra, with the foam and cluster geometry layer as recorded schema forms. Physlib holds zero files on foams and pair potential clusters. This pilot builds the missing problem-level layer only, which Physlib does not hold. The two landed packing libraries of this program are named as background: lean-packing-optimization holds the sphere packing, kissing, and tetrahedra layer, and lean-sphere-geometry-optimization holds the point configuration layer on the sphere. Both name the two bench tasks of this library in their gap files as not stated. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on the Kelvin problem, foams, Lennard-Jones clusters, and Morse clusters. A foam is a partition of space, not a packing of centres or a point configuration on a sphere, and the clusters sit in free space under a pair potential with an attractive well. This library records the problem-level layer of those two areas only. The packing layers of this program sit in their own libraries. The layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: Kelvin and foam greps 0 files in Physlib and 0 in Physics in Lean before this library. No Lennard-Jones or Morse cluster file on either side. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md. The gap files of lean-packing-optimization (G9, G10) and lean-sphere-geometry-optimization (G8, G9) name both bench tasks as not stated.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `ljValue_zero_at_sig` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the Lennard-Jones pair value vanishes at r = sig. The length scale is nonzero, a hypothesis of the theorem.
- `ljValue_double_eps` in [lean/FoamCluster.lean](lean/FoamCluster.lean): doubling the well depth doubles the Lennard-Jones pair value.
- `ljValue_add_eps` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the Lennard-Jones pair value is additive in the well depth.
- `morseValue_zero_at_eq` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the Morse pair value vanishes at the equilibrium factor m = 1.
- `morseValue_pos` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the Morse pair value is positive away from the equilibrium factor at positive depth.
- `morseValue_double_D` in [lean/FoamCluster.lean](lean/FoamCluster.lean): doubling the well depth doubles the Morse pair value.
- `pairSum_pos` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the recorded cluster pair sum is positive at positive data.
- `pairSum_add_u` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the recorded cluster pair sum is additive in the pair value.
- `cellArea_pos` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the recorded foam cell area is positive at positive data.
- `cellArea_double_s` in [lean/FoamCluster.lean](lean/FoamCluster.lean): doubling the length scale multiplies the recorded foam cell area by 4.
- `weairePhelanArea_lt_kelvinCellArea` in [lean/FoamCluster.lean](lean/FoamCluster.lean): the recorded Weaire-Phelan area value is below the recorded Kelvin cell area value. Arithmetic on recorded constants, not a proof about foams.

Two statements sit in the same file, stated and not proved:

- `KelvinFoamStatement`: a recorded schema form of the Kelvin foam class, bench task kelvin-foam. `FoamClass` is a parameter that marks an area value as the mean cell area at unit volume of an equal-volume foam in the recorded class. The schema says a foam area value exists in the recorded class below the recorded Kelvin cell value.
- `ClusterMinEnergyStatement`: a recorded schema form of the Lennard-Jones and Morse cluster minimum energy class, bench task lj-morse-clusters. `ClusterClass` is a parameter that marks an energy value as the energy of a cluster under a Lennard-Jones or Morse pair potential in the recorded class. The schema says a negative cluster energy exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded pair value class: Lennard-Jones vanishing, doubling, and additivity in the well depth, Morse vanishing, positivity, and doubling.
- The recorded cluster class: pair sum positivity and additivity.
- The recorded foam class: cell area positivity and scale growth, and the comparison of the two recorded area values.
- Recorded schema forms, in Lean, of the Kelvin foam class and the cluster minimum energy class.

## What this project does not claim

- It does not build a foam, a partition of space into equal-volume cells, and it does not prove the Weaire-Phelan structure optimal or the Kelvin cell beaten by a built structure. The area comparison is arithmetic on recorded constants.
- It does not build a cluster configuration and it does not find a global minimum energy.
- It does not rebuild the packing libraries of this program. Those hold the packing and sphere configuration layers.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build FoamCluster
```

Exit 0, no sorry. The check compiles lean/FoamCluster.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on the Kelvin problem, foams, Lennard-Jones clusters, and Morse clusters. The two landed packing libraries of this program name both bench tasks as not stated in their gap files. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-foam-cluster-optimization,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-foam-cluster-optimization: Foams and pair potential clusters in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-foam-cluster-optimization}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
