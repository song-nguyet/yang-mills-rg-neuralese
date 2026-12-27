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
> Formulates multi-agent & multi-layer continuous coordinate transformations as **Non-Abelian $SO(3)$ Lattice Yang–Mills Gauge Fields (Wilson Plaquette Holonomy)** and proves deep Transformer steganographic depth-decoherence from **Kadanoff–Wilson Multi-Scale Renormalization Group (RG) Universality** in zero-external-dependency Rust + LLVM `wasm32` SIMD128.
> **📋 Evidence status (Baseline 2026):** claim IDs, seeds, artifacts and limits live in the [claims ledger](https://github.com/song-nguyet/song-nguyet.github.io/blob/main/CLAIMS.md); rerun instructions in [REPRO.md](https://github.com/song-nguyet/song-nguyet.github.io/blob/main/REPRO.md). **External independent reproductions: 0** (2026-12-16). This repository is a **formal-model studio** (layer VIII) on synthetic systems — not empirical physics or neuralese evidence.

## Core Physics & Algorithms

1. **Non-Abelian $SO(3)$ Lattice Gauge Invariance & Rodrigues Yang–Mills Flow (`crates/ymrg-core/src/lattice_yang_mills.rs`):**
   - Certifies machine-precision local gauge invariance $|S_{\text{YM}}[U^G] - S_{\text{YM}}[U]| < 10^{-14}$ under arbitrary private coordinate rotations $G(x) \in SO(3)$ at every `(agent, layer)` site, while annealing non-Abelian semantic curvature vortices by **`> 99%`** along the intrinsic Lie-algebra $\mathfrak{so}(3)$ Rodrigues exponential flow (`||U^T U - I||_F < 1e-13`).
2. **Kadanoff–Wilson Multi-Scale Renormalization Group Decimation (`crates/ymrg-core/src/renormalization_group.rs`):**
   - Coarse-grains `256 -> 8` fine token sites across `5` dyadic RG octaves ($b = 2$), suppressing RG-irrelevant UV covert perturbations by **`> 99.8%`** ($\Delta_{\text{uv}} > 2$) while retaining **`> 95%`** macroscopic IR semantic order at the Wilson–Fisher fixed point.

## Giải Thích Bằng Tiếng Việt
**YANG-MILLS-RG-NEURALESE (`v1.0.0`)** là mảnh ghép số 8 hoàn tất **Bát Tuyệt Khoa Học AI Hậu-Ngôn-Ngữ `@song-nguyet`**, đưa **Lý thuyết Trường Chuẩn Phi Giao Hoán $SO(3)$ trên Mạng Tinh Thể (Wilson Loops & Dòng Gradient Yang–Mills)** và **Nhóm Tái Chuẩn Hóa Đa Thang Đo Kadanoff–Wilson (RG Flow)** vào giải tích sâu chuỗi lớp Transformer: bất biến tuyệt đối (`< 1e-14`) trước mọi phép xoay hệ quy chiếu riêng của từng agent, san phẳng xoáy độ cong ngữ nghĩa `> 99%`, và chứng minh bằng vật lý thống kê vì sao nhiễu giấu tin vi mô tự suy giảm `> 99.8%` qua chiều sâu mạng trong khi ý nghĩa vĩ mô được bảo toàn tại điểm bất động hồng ngoại.

## License
MIT License — see [LICENSE](LICENSE).
