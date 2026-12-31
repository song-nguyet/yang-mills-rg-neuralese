# Lean 4 verification for `yang-mills-rg-neuralese`

This directory is a kernel-only Lean 4 model contribution for the algebraic core
of this repository. It mirrors the audit suite at
https://github.com/song-nguyet/neuralese-lean-verify.

## Files
- `NeuraleseVerify/YangMillsRG.lean` — main model for this repository
- `NeuraleseVerify/Basic.lean` — shared rational algebra helpers

## Run
Use a Lean 4.39+ toolchain (e.g. the source-built stage1 on the project machine):

```sh
cd lean
lake build
```

`decide +kernel` is used for finite/exact arithmetic; there is no `sorry`,
no custom axiom, and no native-evaluation axiom. The expected transitive axioms
are only Lean's `propext`, `Classical.choice`, `Quot.sound`.

## Key theorem names
m3_ext, mul_assoc, mul_id_left, mul_id_right, trace_mul_comm, trace_mul_cyclic3, rot3_orthogonal, rot3_identity

## Scope
This is a reduced algebraic model, not a proof of equivalence to the full
Rust/Python/JavaScript/WASM implementation or of empirical benchmark claims.
See `AUDIT.md` in neuralese-lean-verify for the complete per-repository audit.
