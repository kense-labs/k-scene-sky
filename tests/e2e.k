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
    print("E2E OK");
}
