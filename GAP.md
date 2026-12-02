# GAP, lean-foam-cluster-optimization

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Kelvin problem, bench task kelvin-foam: the equal-volume foam with the least surface area. The Kelvin cell was Kelvin's candidate of 1887. The Weaire-Phelan structure beats it. Source: Weaire and Phelan, A counter-example to Kelvin's conjecture on minimal surfaces, Philosophical Magazine Letters 69 (1994). Status: stated in Lean as a recorded schema form, KelvinFoamStatement, with `FoamClass` as a parameter, not proved. No foam, no partition of space, and no cell is defined in this file. The two area values are recorded constants, and their comparison is proved as arithmetic only.
- G2: The optimality of the Weaire-Phelan structure: that no equal-volume foam has less surface area. Source: open. Status: not built here. The recorded comparison in this file does not touch optimality.
- G3: The cluster minimum energy problem, bench task lj-morse-clusters: the global minimum energy configuration of a cluster under the Lennard-Jones pair potential, at each atom count. Source: Wales and Doye, Global optimization by basin-hopping and the lowest energy structures of Lennard-Jones clusters containing up to 110 atoms, Journal of Physical Chemistry A 101 (1997), for the record structures. The global minimum at each count stands open as a theorem. Status: stated in Lean as a recorded schema form, ClusterMinEnergyStatement, with `ClusterClass` as a parameter, not proved. No cluster configuration is defined in this file.
- G4: The Morse cluster problem: the global minimum under the Morse pair potential, at each atom count and each range parameter. Source: open. Status: stated in the same recorded schema form, ClusterMinEnergyStatement, not proved. The exponential factor of the Morse potential is recorded as a parameter m in this file; the exponential itself is not built here.
- G5: The geometry link: from the recorded pair values of this file to configurations of points in Euclidean space with pair distances, cluster energies as sums over pairs of a configuration, and foams as partitions of space with cell volumes and wall areas. Source: open in Lean. The recorded class is proved in this file. The Euclidean configuration layer and the partition layer are not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: Lennard-Jones vanishing at r = sig, doubling and additivity in the well depth, Morse vanishing at the equilibrium factor, positivity away from it, and doubling, pair sum positivity and additivity, foam cell area positivity and scale growth, and the comparison of the two recorded area values.
- It states the Kelvin foam class and the cluster minimum energy class as recorded schema forms. It does not prove them.
- It does not solve the bench tasks kelvin-foam or lj-morse-clusters.
- It does not build a foam, a partition of space, a cluster configuration, or an exponential.
