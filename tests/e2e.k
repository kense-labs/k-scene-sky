import std;
import scene_sky from "..";

fn main() {
    var q = scene_sky::SkyQuery { elevation_deg: 45, turbidity: 2, zenith_luma: 900, horizon_luma: 600, ground_luma: 200 };
    let r = scene_sky::sample_environment(q);
    assert(r.ok && r.irradiance == 750 && r.above_horizon);

    var bad = scene_sky::SkyQuery { elevation_deg: -100, turbidity: 2, zenith_luma: 900, horizon_luma: 600, ground_luma: 200 };
    let e = scene_sky::sample_environment(bad);
    assert(!e.ok && e.rc == 1);
    assert(scene_sky::sky_diagnostic(e.rc) == "elevation_out_of_range");
    assert(scene_sky::sky_diagnostic(0) == "ok");
    assert(scene_sky::sky_diagnostic(1) == "elevation_out_of_range");
    assert(scene_sky::sky_diagnostic(2) == "invalid_turbidity");
    assert(scene_sky::sky_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_sky::SkyQuery { elevation_deg: 45, turbidity: 0, zenith_luma: 900, horizon_luma: 600, ground_luma: 200 };
    let cov_r_1 = scene_sky::sample_environment(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_neg = scene_sky::SkyQuery { elevation_deg: -45, turbidity: 2, zenith_luma: 900, horizon_luma: 600, ground_luma: 200 };
    let cov_rn = scene_sky::sample_environment(cov_neg);
    assert(cov_rn.ok && !cov_rn.above_horizon && cov_rn.irradiance == 400);
    print("E2E OK");
}
