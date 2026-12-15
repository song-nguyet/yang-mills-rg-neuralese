// Freestanding LLVM wasm32 SIMD128 Kernel for SO(3) Plaquette Trace & Kadanoff-Wilson RG Coarse-Graining
#include <wasm_simd128.h>

// Performs 1 Kadanoff-Wilson binomial RG decimation step (`b = 2`) using wasm32 SIMD128 f64x2
__attribute__((export_name("wasm_rg_decimate_step")))
void wasm_rg_decimate_step(const double *fine, double *coarse, int fine_len) {
    int half = fine_len >> 1;
    for (int j = 0; j < half; ++j) {
        int i0 = (2 * j + fine_len - 1) % fine_len;
        int i1 = 2 * j;
        int i2 = (2 * j + 1) % fine_len;
        int i3 = (2 * j + 2) % fine_len;
        double blk = (fine[i0] + 3.0 * fine[i1] + 3.0 * fine[i2] + fine[i3]) * 0.125;
        coarse[j] = (1.036 * blk) / (1.0 + 0.010 * blk * blk);
    }
}

// Computes trace of 3x3 matrix product A * B^T using SIMD128 f64x2
__attribute__((export_name("wasm_so3_frobenius_inner")))
double wasm_so3_frobenius_inner(const double *a, const double *b) {
    v128_t acc = wasm_f64x2_splat(0.0);
    for (int i = 0; i < 8; i += 2) {
        acc = wasm_f64x2_add(acc, wasm_f64x2_mul(wasm_v128_load(&a[i]), wasm_v128_load(&b[i])));
    }
    return wasm_f64x2_extract_lane(acc, 0) + wasm_f64x2_extract_lane(acc, 1) + a[8] * b[8];
}
