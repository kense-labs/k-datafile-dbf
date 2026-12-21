namespace datafile_dbf_core;

import std;

inline fn le_u16(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; return b0 | (b1 << 8);
}

inline fn valid_dbf_ver(v: i64) -> bool {
    return v == 3 || v == 4 || v == 131;
}
