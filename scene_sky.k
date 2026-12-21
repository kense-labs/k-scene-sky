namespace scene_sky;

import std;
import .internal.scene_sky_core;

struct SkyQuery {
    elevation_deg: i64 = 45,
    turbidity:     i64 = 2,
    zenith_luma:   i64 = 900,
    horizon_luma:  i64 = 600,
    ground_luma:   i64 = 200,
}

struct EnvSample {
    ok:            bool = false,
    rc:            i64  = 0,
    irradiance:    i64  = 0,
    above_horizon: bool = false,
}

inline fn sky_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "elevation_out_of_range"; }
    if rc == 2 { return "invalid_turbidity"; }
    return "unknown_error";
}

inline fn sample_environment(req: SkyQuery&) -> EnvSample {
    if req.elevation_deg < -90 || req.elevation_deg > 90 {
        return EnvSample { ok: false, rc: 1, .. };
    }
    if req.turbidity < 1 || req.turbidity > 10 {
        return EnvSample { ok: false, rc: 2, .. };
    }
    let irr = scene_sky_core::sky_irradiance(req.elevation_deg, req.zenith_luma, req.horizon_luma, req.ground_luma);
    return EnvSample { ok: true, rc: 0, irradiance: irr, above_horizon: req.elevation_deg >= 0 };
}
