import std;
import geometry_voronoi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let s1xs: const i64[4] = [0, 1, 3, 5];
    let ws:   const i64[4] = [0, 2, 4, 6];
    for si in 0..4 {
        for wi in 0..4 {
            let sx: const i64[2] = [0, s1xs[si]];
            let sy: const i64[2] = [0, 0];
            let exp = ws[wi] > 0 && s1xs[si] != 0;
            let r = geometry_voronoi::partition_plane(sx[..], sy[..], 2, ws[wi], 2);
            let post = if exp {
                r.rc == 0 && r.total_cells == ws[wi] * 2 && (r.site0_cells + r.site1_cells == r.total_cells)
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
