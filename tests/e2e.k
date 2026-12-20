import std;
import datafile_dbf from "..";

fn main() {
    // ver=3, 2 records, hdr_len=8, rec_len=2; rec0=' ' (active), rec1='*' (deleted)
    let buf: const u8[12] = [3, 2, 0, 8, 0, 2, 0, 13, 32, 65, 42, 66];
    let r = datafile_dbf::read_records(buf[..]);
    assert(r.ok && r.record_count == 2 && r.active_records == 1 && r.last_offset == 12);

    let trunc: const u8[10] = [3, 2, 0, 8, 0, 2, 0, 13, 32, 65];
    let rt = datafile_dbf::read_records(trunc[..]);
    assert(!rt.ok && rt.rc == 4 && rt.last_offset == 10);
    assert(datafile_dbf::dbf_diagnostic(rt.rc) == "truncated_dbf_records");

    let short_d: const u8[4] = [3, 0, 0, 8];
    let b1 = datafile_dbf::read_records(short_d[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_v: const u8[8] = [99, 0, 0, 8, 0, 2, 0, 13];
    let b2 = datafile_dbf::read_records(bad_v[..]);
    assert(!b2.ok && b2.rc == 2);
    let bad_l: const u8[8] = [3, 0, 0, 4, 0, 2, 0, 13];
    let b3 = datafile_dbf::read_records(bad_l[..]);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_dbf::dbf_diagnostic(0) == "ok");
    assert(datafile_dbf::dbf_diagnostic(1) == "truncated_dbf_header");
    assert(datafile_dbf::dbf_diagnostic(2) == "unsupported_dbf_version");
    assert(datafile_dbf::dbf_diagnostic(3) == "invalid_dbf_layout");
    print("E2E OK");
}
