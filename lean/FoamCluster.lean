import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-foam-cluster-optimization, Tier 1 pilot

This library builds the recorded problem-level layer of
the two packing problems the landed packing libraries
name as not stated: the Kelvin foam problem and the
Lennard-Jones and Morse cluster problems. It records
the Lennard-Jones pair value, the Morse pair value,
the recorded cluster pair sum, the recorded foam cell
area at a length scale, and the two recorded foam area
values of the Kelvin cell and the Weaire-Phelan
structure. It states the Kelvin foam class and the
cluster minimum energy class as recorded schema forms
in the same file.

The proved layer is elementary real algebra. The
Lennard-Jones value is recorded as
4 * eps * ((sig / r)^12 - (sig / r)^6), and this file
proves it vanishes at r = sig, doubles in eps, and is
additive in eps. The Morse value is recorded as
D * (1 - m)^2, with m the recorded exponential decay
factor, equal to 1 at the equilibrium distance, and
this file proves it vanishes at m = 1, is positive
away from equilibrium at positive depth, and doubles
in D. The recorded cluster pair sum is k * u, and this
file proves its positivity and its additivity in the
pair value. The recorded foam cell area is A * s^2,
and this file proves its positivity and its factor 4
growth when the length scale doubles. The recorded
Weaire-Phelan area value 5288 / 1000 is proved below
the recorded Kelvin area value 5306 / 1000, both at
unit cell volume. That comparison is arithmetic on the
recorded values. It is not a proof about foams.

The stated layer is the geometry layer. The Kelvin
foam class (bench task kelvin-foam) and the cluster
minimum energy class (bench task lj-morse-clusters)
are stated as recorded schema forms with named
parameters. Each one is labelled a recorded schema
form in its docstring. No foam partition, no cluster
configuration, and no optimality result of that layer
is proved here. That layer is the GAP step. The two
landed packing libraries of this program,
lean-packing-optimization and
lean-sphere-geometry-optimization, name both bench
tasks in their gap files as not stated: a foam is a
partition of space, not a packing of centres or a
point configuration on a sphere, and the clusters sit
in free space under a pair potential with an
attractive well. This library records the problem
level layer of those two areas only.

Physlib holds zero files on foams, the Kelvin problem,
Lennard-Jones clusters, and Morse clusters. The
recount of the expansion run records Kelvin and foam
greps at 0 files on both sides, and no Lennard-Jones
or Morse cluster file on either side. The recount is
in the expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The OpenRSI problem classes this library records: the
Kelvin problem, bench task kelvin-foam, equal-volume
foams with the least surface area, where the
Weaire-Phelan structure beats the Kelvin cell, and
the Lennard-Jones and Morse cluster problems, bench
task lj-morse-clusters, global minima of pair
potential clusters in free space.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the foam and cluster classes. It does not prove
them. GAP.md names each gap.
-/

namespace FoamCluster

/-- The recorded Lennard-Jones pair value:
4 * eps * ((sig / r)^12 - (sig / r)^6), with well
depth eps, length scale sig, and pair distance r. -/
noncomputable def ljValue (eps sig r : ℝ) : ℝ :=
  4 * eps * ((sig / r) ^ 12 - (sig / r) ^ 6)

/-- The recorded Morse pair value: D * (1 - m)^2,
with well depth D and recorded exponential decay
factor m. The factor m is 1 at the equilibrium
distance, so the value vanishes there and is
positive away from it. The exponential itself is
not built here. -/
noncomputable def morseValue (D m : ℝ) : ℝ :=
  D * (1 - m) ^ 2

/-- The recorded cluster pair sum: k * u, with k the
recorded pair count as a real number and u the
recorded pair value. The cluster configuration
itself is not built here. -/
noncomputable def pairSum (k u : ℝ) : ℝ := k * u

/-- The recorded foam cell area at a length scale:
A * s^2, with A the recorded area value at unit
scale and s the length scale. -/
noncomputable def cellArea (A s : ℝ) : ℝ := A * s ^ 2

/-- The recorded Kelvin cell area value at unit cell
volume: 5306 / 1000. A recorded constant of the
class, not a computed foam area. -/
noncomputable def kelvinCellArea : ℝ := 5306 / 1000

/-- The recorded Weaire-Phelan area value at unit
cell volume: 5288 / 1000. A recorded constant of the
class, from Weaire and Phelan (1994), not a computed
foam area. -/
noncomputable def weairePhelanArea : ℝ := 5288 / 1000

/-- A recorded schema form of the Kelvin foam class,
bench task kelvin-foam. `FoamClass` is a parameter:
`FoamClass a` marks the area value a as the mean
cell area at unit volume of an equal-volume foam in
the recorded class. The schema says a foam area
value exists in the recorded class below the
recorded Kelvin cell value. The foam itself, a
partition of space into equal-volume cells, is not
built here. That layer is the GAP step. This file
does not prove this statement. -/
def KelvinFoamStatement (FoamClass : ℝ → Prop) :
    Prop :=
  ∃ a : ℝ, FoamClass a ∧ 0 < a ∧ a < kelvinCellArea

/-- A recorded schema form of the Lennard-Jones and
Morse cluster minimum energy class, bench task
lj-morse-clusters. `ClusterClass` is a parameter:
`ClusterClass e` marks the energy value e as the
energy of a cluster under a Lennard-Jones or Morse
pair potential in the recorded class. The schema
says a negative cluster energy exists in the
recorded class: a bound cluster. The cluster
configuration, and the global minimum over
configurations, are not built here. That layer is
the GAP step. This file does not prove this
statement. -/
def ClusterMinEnergyStatement
    (ClusterClass : ℝ → Prop) : Prop :=
  ∃ e : ℝ, ClusterClass e ∧ e < 0

/-- The Lennard-Jones pair value vanishes at
r = sig. The length scale is nonzero, a hypothesis
of the theorem. -/
theorem ljValue_zero_at_sig {eps sig : ℝ}
    (hsig : sig ≠ 0) : ljValue eps sig sig = 0 := by
  unfold ljValue
  rw [div_self hsig]
  norm_num

/-- Doubling the well depth doubles the Lennard-Jones
pair value. -/
theorem ljValue_double_eps (eps sig r : ℝ) :
    ljValue (2 * eps) sig r
      = 2 * ljValue eps sig r := by
  unfold ljValue
  ring

/-- The Lennard-Jones pair value is additive in the
well depth: the value at a sum of two depths is the
sum of the two values. -/
theorem ljValue_add_eps (e1 e2 sig r : ℝ) :
    ljValue (e1 + e2) sig r
      = ljValue e1 sig r + ljValue e2 sig r := by
  unfold ljValue
  ring

/-- The Morse pair value vanishes at the equilibrium
factor m = 1. -/
theorem morseValue_zero_at_eq (D : ℝ) :
    morseValue D 1 = 0 := by
  unfold morseValue
  norm_num

/-- The Morse pair value is positive away from the
equilibrium factor at positive depth. The positivity
of D and the factor being off 1 are hypotheses of
the theorem. -/
theorem morseValue_pos {D m : ℝ} (hD : 0 < D)
    (hm : m ≠ 1) : 0 < morseValue D m := by
  unfold morseValue
  have h : (1 - m) ^ 2 > 0 := by
    apply sq_pos_of_ne_zero
    intro hcon
    apply hm
    linarith
  positivity

/-- Doubling the well depth doubles the Morse pair
value. -/
theorem morseValue_double_D (D m : ℝ) :
    morseValue (2 * D) m
      = 2 * morseValue D m := by
  unfold morseValue
  ring

/-- The recorded cluster pair sum is positive at
positive data. The positivity of k and of u are
hypotheses of the theorem. -/
theorem pairSum_pos {k u : ℝ} (hk : 0 < k)
    (hu : 0 < u) : 0 < pairSum k u :=
  mul_pos hk hu

/-- The recorded cluster pair sum is additive in the
pair value: the sum at a sum of two pair values is
the sum of the two sums. -/
theorem pairSum_add_u (k u1 u2 : ℝ) :
    pairSum k (u1 + u2)
      = pairSum k u1 + pairSum k u2 := by
  unfold pairSum
  ring

/-- The recorded foam cell area is positive at
positive data. The positivity of A and of s are
hypotheses of the theorem. -/
theorem cellArea_pos {A s : ℝ} (hA : 0 < A)
    (hs : 0 < s) : 0 < cellArea A s := by
  unfold cellArea
  positivity

/-- Doubling the length scale multiplies the recorded
foam cell area by 4. -/
theorem cellArea_double_s (A s : ℝ) :
    cellArea A (2 * s) = 4 * cellArea A s := by
  unfold cellArea
  ring

/-- The recorded Weaire-Phelan area value is below
the recorded Kelvin cell area value, both at unit
cell volume. This is arithmetic on the recorded
constants. It is not a proof about foams. -/
theorem weairePhelanArea_lt_kelvinCellArea :
    weairePhelanArea < kelvinCellArea := by
  unfold weairePhelanArea kelvinCellArea
  norm_num

end FoamCluster

#print axioms FoamCluster.ljValue_zero_at_sig
#print axioms FoamCluster.ljValue_double_eps
#print axioms FoamCluster.ljValue_add_eps
#print axioms FoamCluster.morseValue_zero_at_eq
#print axioms FoamCluster.morseValue_pos
#print axioms FoamCluster.morseValue_double_D
#print axioms FoamCluster.pairSum_pos
#print axioms FoamCluster.pairSum_add_u
#print axioms FoamCluster.cellArea_pos
#print axioms FoamCluster.cellArea_double_s
#print axioms FoamCluster.weairePhelanArea_lt_kelvinCellArea
