import std;
import geometry_voronoi from "..";

fn main() {
    let sx: const i64[2] = [0, 3];
    let sy: const i64[2] = [0, 0];
    let r = geometry_voronoi::partition_plane(sx[..], sy[..], 2, 4, 2);
    assert(r.ok && r.total_cells == 8 && r.site0_cells == 4 && r.site1_cells == 4);

    let dup_x: const i64[2] = [1, 1];
    let dup_y: const i64[2] = [2, 2];
    let bad = geometry_voronoi::partition_plane(dup_x[..], dup_y[..], 2, 4, 4);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_voronoi::voronoi_diagnostic(bad.rc) == "duplicate_voronoi_sites");

    let b1 = geometry_voronoi::partition_plane(sx[..], sy[..], 1, 4, 2);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_voronoi::voronoi_diagnostic(0) == "ok");
    assert(geometry_voronoi::voronoi_diagnostic(1) == "invalid_site_count_or_grid");
    print("E2E OK");
}
