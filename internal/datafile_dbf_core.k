namespace datafile_dbf_core;

import std;

fn le_u16(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256;
}

fn valid_dbf_ver(v: i64) -> bool {
    return v == 3 || v == 4 || v == 131;
}
