namespace geometry_voronoi_core;

import std;

fn dist2(ax: i64, ay: i64, bx: i64, by: i64) -> i64 {
    let dx = ax - bx;
    let dy = ay - by;
    return dx * dx + dy * dy;
}
