namespace scene_sky_core;

import std;

inline fn sky_irradiance(elev: i64, zenith: i64, horizon: i64, ground: i64) -> i64 {
    if elev >= 0 {
        return horizon + ((zenith - horizon) * elev) / 90;
    }
    return horizon + ((ground - horizon) * (-elev)) / 90;
}
