use std::env;
use std::fs;
use std::path::PathBuf;
use std::time::Instant;

use ymrg_core::lattice_yang_mills::run_lattice_yang_mills_suite;
use ymrg_core::renormalization_group::run_kadanoff_wilson_rg_flow;

fn run_verification(out_dir: PathBuf) -> Result<(), String> {
    let t0 = Instant::now();
    fs::create_dir_all(&out_dir).map_err(|e| e.to_string())?;

    let ym = run_lattice_yang_mills_suite(6, 6, 160, 0.14);
    let rg = run_kadanoff_wilson_rg_flow(256, 5);
    let ms = t0.elapsed().as_secs_f64() * 1000.0;

    let report = format!(
        "{{\n  \"engine\": \"YANG-MILLS-RG-NEURALESE v1.0.0 Zero-Dependency Rust Non-Abelian Lattice Gauge & Renormalization Group Core\",\n  \"runtime_ms\": {:.2},\n  \"claim_scope\": \"synthetic_gauge_lattice_and_scalar_ring_no_transformer_measurements\",\n  \"so3_lattice_yang_mills\": {{\n    \"lattice_nx\": {},\n    \"lattice_ny\": {},\n    \"num_plaquettes\": {},\n    \"local_gauge_invariance_action_diff\": {:.16},\n    \"initial_wilson_action\": {:.6},\n    \"final_wilson_action\": {:.6},\n    \"action_reduction_pct\": {:.2},\n    \"initial_mean_wilson_loop\": {:.6},\n    \"final_mean_wilson_loop\": {:.6},\n    \"strictly_monotone_ym_flow\": {},\n    \"max_so3_manifold_drift\": {:.15}\n  }},\n  \"kadanoff_wilson_renormalization_group\": {{\n    \"initial_fine_lattice_sites\": {},\n    \"rg_decimation_octaves\": {},\n    \"semantic_order_retention_pct\": {:.2},\n    \"irrelevant_uv_stego_suppression_pct\": {:.4},\n    \"effective_uv_rg_exponent\": {:.4}\n  }}\n}}\n",
        ms,
        ym.lattice_nx,
        ym.lattice_ny,
        ym.num_plaquettes,
        ym.gauge_invariance_action_diff,
        ym.initial_wilson_action,
        ym.final_wilson_action,
        ym.action_reduction_pct,
        ym.initial_mean_wilson_loop,
        ym.final_mean_wilson_loop,
        ym.strictly_monotone_ym_flow,
        ym.max_so3_manifold_drift,
        rg.initial_fine_lattice_sites,
        rg.rg_decimation_octaves,
        rg.semantic_order_retention_pct,
        rg.irrelevant_stego_suppression_pct,
        rg.effective_uv_rg_exponent
    );

    fs::write(out_dir.join("ymrg_telemetry.json"), &report).map_err(|e| e.to_string())?;
    println!("{report}");
    Ok(())
}

fn main() {
    let args: Vec<String> = env::args().collect();
    let dir = args
        .get(2)
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("artifacts"));
    if let Err(e) = run_verification(dir) {
        eprintln!("Error: {e}");
        std::process::exit(1);
    }
}
