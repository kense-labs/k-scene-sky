import std;
import scene_sky from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let els:   i64[4] = [-100, -45, 0, 90];
    let turbs: i64[2] = [0, 3];
    for ei in 0..4 {
        for ti in 0..2 {
            let el = els[ei];
            let tb = turbs[ti];
            var q = scene_sky::SkyQuery { elevation_deg: el, turbidity: tb, zenith_luma: 900, horizon_luma: 600, ground_luma: 200 };
            let res = scene_sky::sample_environment(q);
            let exp = (el >= -90 && el <= 90) && (tb >= 1);
            let post = if exp {
                res.rc == 0 && res.irradiance >= 200 && res.irradiance <= 900 && res.above_horizon == (el >= 0)
            } else {
                res.rc > 0 && res.irradiance == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
