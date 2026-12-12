import std;
import test_snapshot from "..";
import os;

fn main() {
    let path = str("test-", random_seed()); var d = test_snapshot::Difference { .. };
    assert(!test_snapshot::compare_snapshot(path, "abc", false, d) && test_snapshot::compare_snapshot(path, "abc", true, d));
    assert(!test_snapshot::compare_snapshot(path, "abd", false, d) && d.offset == 2 && test_snapshot::compare_snapshot(path, "abc", false, d));
    assert(delete_file(path));
    print("E2E OK");
}
