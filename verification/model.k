import std;
import datafile_dbf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers: const u8[2] = [3, 9];
    let cnts: const u8[4] = [0, 1, 2, 3];
    let f0s:  const u8[2] = [32, 42];
    for vi in 0..2 {
        for ci in 0..4 {
            for fi in 0..2 {
                let buf: const u8[12] = [vers[vi], cnts[ci], 0, 8, 0, 2, 0, 13, f0s[fi], 65, 32, 66];
                let exp = vers[vi] == 3 && (cnts[ci] as i64) <= 2;
                let r = datafile_dbf::read_records(buf[..]);
                let post = if exp { r.rc == 0 && r.record_count == (cnts[ci] as i64) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
