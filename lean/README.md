# Lean 4 verification for `yang-mills-rg-neuralese`

Kernel-only Lean 4 model contribution (182-theorem suite snapshot) for the algebraic core of this repository.
Mirror/audit: https://github.com/song-nguyet/neuralese-lean-verify

## Run
```sh
cd lean
lake build
```

No `sorry`, no custom axiom, no native evaluation axiom; expected axioms are only `propext`, `Classical.choice`, `Quot.sound`.

## Key theorem names
m3_ext, mul_assoc, mul_id_left, mul_id_right, trace_mul_comm, trace_mul_cyclic3, rot3_orthogonal, rot3_identity, rot3_compose, cancel_pair

## Scope
Reduced algebraic model; not a proof of equivalence to the full implementation or empirical claims. See AUDIT.md in neuralese-lean-verify.
