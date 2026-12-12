namespace test_snapshot;

import std;
import os;

struct Difference { offset: i64 = -1, expected: i64 = 0, actual: i64 = 0 }
fn compare(a: const u8[:], b: const u8[:]) -> Difference {
    let n = min(a.len, b.len); for i in n { if a[i] != b[i] { return Difference { i, a.len, b.len }; } }
    return Difference { if a.len == b.len { -1 } else { n }, a.len, b.len };
}
fn compare_snapshot(path: const u8[:], value: const u8[:], update: bool, d: Difference&) -> bool {
    var data: u8[>..] = []; let exists = read_file(path, data);
    if !exists && !update { return false; }
    d = compare(data, value);
    if exists && d.offset < 0 { return true; }
    return update && write_file_atomic(path, value);
}
