namespace datafile_dbf;

import std;
import .internal.datafile_dbf_core;

struct DbfSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    record_count:   i64  = 0,
    active_records: i64  = 0,
    last_offset:    i64  = 0,
}

inline fn dbf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_dbf_header"; }
    if rc == 2 { return "unsupported_dbf_version"; }
    if rc == 3 { return "invalid_dbf_layout"; }
    return "truncated_dbf_records";
}

inline fn read_records(buf: const u8[:]) -> DbfSummary {
    // Compact DBF header: [0]=ver, [1..3]=rec_count LE, [3..5]=hdr_len LE (>=8), [5..7]=rec_len LE (>=2)
    if buf.len < 8 {
        return DbfSummary { ok: false, rc: 1, last_offset: buf.len, .. };
    }
    if !datafile_dbf_core::valid_dbf_ver(buf[0] as i64) {
        return DbfSummary { ok: false, rc: 2, last_offset: 0, .. };
    }
    let rec_count = datafile_dbf_core::le_u16(buf, 1);
    let hdr_len = datafile_dbf_core::le_u16(buf, 3);
    let rec_len = datafile_dbf_core::le_u16(buf, 5);
    if hdr_len < 8 || rec_len < 2 {
        return DbfSummary { ok: false, rc: 3, last_offset: 7, .. };
    }
    if buf.len < hdr_len + rec_count * rec_len {
        let complete = if buf.len > hdr_len { (buf.len - hdr_len) / rec_len } else { 0 };
        return DbfSummary { ok: false, rc: 4, record_count: complete, last_offset: hdr_len + complete * rec_len, .. };
    }
    var active: i64 = 0;
    for i in 0..rec_count {
        let off = hdr_len + i * rec_len;
        let flag: u8 = if off >= 0 && off < buf.len { buf[off] } else { 0 };
        if flag == 32 { active += 1; } // 0x20 active, 0x2A deleted
    }
    return DbfSummary { ok: true, rc: 0, record_count: rec_count, active_records: active, last_offset: hdr_len + rec_count * rec_len };
}
