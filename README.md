# YANG-MILLS-RG-NEURALESE — Non-Abelian $SO(3)$ Lattice Gauge Theory & Kadanoff–Wilson Renormalization Group

> 📖 **[Yang-Mills-RG-Neuralese Explained — full scientific explainer (EN/VI) / Giải thích khoa học đầy đủ song ngữ Anh–Việt](https://song-nguyet.github.io/yang-mills-rg-neuralese-explained.html)** ([mirror in this repo's Pages](https://song-nguyet.github.io/yang-mills-rg-neuralese/explained.html))


> **Zenodo DOI:** [`10.5281/zenodo.25467779`](https://doi.org/10.5281/zenodo.25467779) (record version `1.0.0`; archived from the archive-only patch release `v1.0.1`).

<p align="center">
  <a href="https://github.com/song-nguyet/yang-mills-rg-neuralese/actions"><img src="https://img.shields.io/github/actions/workflow/status/song-nguyet/yang-mills-rg-neuralese/ci.yml?branch=main&label=Lattice%20Yang--Mills%20%26%20RG%20Rust%20CI" alt="CI Status" /></a>
  <a href="https://song-nguyet.github.io/yang-mills-rg-neuralese/"><img src="https://img.shields.io/badge/Live%20Gauge%20%26%20RG%20Studio-LLVM%20WASM%20SIMD128-38bdf8" alt="Live Studio" /></a>
  <a href="https://github.com/song-nguyet/yang-mills-rg-neuralese/releases/tag/v1.0.0"><img src="https://img.shields.io/badge/Release-v1.0.0%20(Multi--OS%20%2B%20PDF)-10b981" alt="v1.0.0" /></a>
  <img src="https://img.shields.io/badge/Rust%20Core-Zero%20External%20Crates-fbbf24" alt="Zero External Crates" />
</p>

<p align="center">
  <img src="assets/yang_mills_rg_telemetry.png" alt="Yang-Mills-RG-Neuralese Verified Telemetry" width="100%" />
</p>

<p align="center">
  <a href="https://song-nguyet.github.io/yang-mills-rg-neuralese/"><b>🚀 Launch Live WASM SIMD128 Lattice Yang–Mills &amp; RG Studio</b></a> •
  <a href="https://github.com/song-nguyet/yang-mills-rg-neuralese/releases/download/v1.0.0/Yang_Mills_RG_Neuralese_Paper_v1.0.pdf"><b>📄 Download Compiled Paper PDF</b></a> •
  <a href="https://song-nguyet.github.io/"><b>🌐 @song-nguyet Unified 3D Observatory &amp; NeuraleseBench-v1</b></a>
</p>

> **Part VIII of the Post-Language Scientific AI ecosystem (originally released as the Octalogy; current ecosystem: 13 repositories — see the hub):**
> Demonstrates Wilson plaquette gauge invariance and Kadanoff–Wilson inspired coarse-graining on two synthetic lattices.
> **📋 Evidence status (Baseline 2026):** claim IDs, seeds, artifacts and limits live in the [claims ledger](https://github.com/song-nguyet/song-nguyet.github.io/blob/main/CLAIMS.md); rerun instructions in [REPRO.md](https://github.com/song-nguyet/song-nguyet.github.io/blob/main/REPRO.md). **External independent reproductions: 0** (2026-12-16). This repository is a **formal-model studio** (layer VIII) on synthetic systems — not empirical physics or neuralese evidence.

## Core Physics & Algorithms

1. **Non-Abelian $SO(3)$ Lattice Gauge Invariance & Rodrigues Yang–Mills Flow (`crates/ymrg-core/src/lattice_yang_mills.rs`):**
   - On the synthetic `6 × 6` gauge fixture, the tested local rotations preserve Wilson action to floating-point tolerance and the 160-step flow reduces action by over 99%.
2. **Kadanoff–Wilson Multi-Scale Renormalization Group Decimation (`crates/ymrg-core/src/renormalization_group.rs`):**
   - A prescribed smoothing, decimation and rescaling rule reduces a synthetic 1D ring from `256 → 8` sites over five octaves. UV remainder energy falls by `99.9921%`; IR energy finishes at `102.06%` of its initial value. The legacy `effective_uv_rg_exponent` is an endpoint decay estimate, not a scaling dimension or a measurement on Transformer layers.

## Giải Thích Bằng Tiếng Việt
**YANG-MILLS-RG-NEURALESE** minh họa trường chuẩn SO(3) và phép thô hóa trên mạng tổng hợp. Kết quả chỉ áp dụng cho cấu hình mô phỏng; không đo lớp Transformer hay xác lập điểm bất động Wilson–Fisher.

## License
MIT License — see [LICENSE](LICENSE).
