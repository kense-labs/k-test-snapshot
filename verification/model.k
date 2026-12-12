import std;
import test_snapshot from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 81 { let n = i / 9; let j = i % 9; var b = str("abcdefgh"); if j < 8 { b[j] = 90; }
        let d = test_snapshot::compare("abcdefgh"[..n], b[..n]); law(i, j >= n, d.offset < 0, d.offset == (if j < n { j } else { -1 }) && d.actual == n && d.expected == n); }
}
