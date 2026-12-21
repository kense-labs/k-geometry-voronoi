namespace geometry_voronoi;

import std;
import .internal.geometry_voronoi_core;

struct VoronoiSummary {
    ok:          bool = false,
    rc:          i64  = 0,
    total_cells: i64  = 0,
    site0_cells: i64  = 0,
    site1_cells: i64  = 0,
}

inline fn voronoi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_site_count_or_grid"; }
    return "duplicate_voronoi_sites";
}

inline fn partition_plane(sx: const i64[:], sy: const i64[:], n: i64, grid_w: i64, grid_h: i64) -> VoronoiSummary {
    if n < 2 || n > 8 || n > sx.len || n > sy.len || grid_w <= 0 || grid_h <= 0 || grid_w > 16 || grid_h > 16 {
        return VoronoiSummary { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        for j in (i + 1)..n {
            if sx[i] == sx[j] && sy[i] == sy[j] {
                return VoronoiSummary { ok: false, rc: 2, .. };
            }
        }
    }
    var c0: i64 = 0;
    var c1: i64 = 0;
    for y in 0..grid_h {
        for x in 0..grid_w {
            var best: i64 = 0;
            var best_d = geometry_voronoi_core::dist2(x, y, sx[0], sy[0]);
            for k in 1..n {
                let d = geometry_voronoi_core::dist2(x, y, sx[k], sy[k]);
                if d < best_d { best_d = d; best = k; }
            }
            if best == 0 { c0 += 1; } else if best == 1 { c1 += 1; }
        }
    }
    return VoronoiSummary { ok: true, rc: 0, total_cells: grid_w * grid_h, site0_cells: c0, site1_cells: c1 };
}
