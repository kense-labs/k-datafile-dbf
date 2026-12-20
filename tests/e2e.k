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
    print("E2E OK");
}
