import std;
import collections_skip from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0; for order in 2 { for removed in 14 { for query in 15 {
        var t = collections_skip::List { .. };
        for j in 12 { let n = if order == 0 { j } else { 11 - j }; collections_skip::put(t, n * 2, n + 1); }
        let update = collections_skip::put(t, 10, 99);
        let rc = collections_skip::erase(t, removed * 2); let key = query * 2 - order;
        var entries: collections_skip::Pair[>..] = []; collections_skip::entries(t, entries);
        var n = 0; var first = -1; var ok = update == 2 && (rc == 0) == (removed < 12);
        for j in 12 { if j != removed {
            if n >= entries.len || entries[n].key != j * 2 || entries[n].value != (if j == 5 { 99 } else { j + 1 }) { ok = false; }
            if first < 0 && j * 2 >= key { first = j; } n += 1;
        } }
        var out = collections_skip::Pair { value: 111, .. }; let found = collections_skip::lower_bound(t, key, out);
        if first >= 0 { ok = ok && out.key == first * 2 && out.value == (if first == 5 { 99 } else { first + 1 }); } else { ok = ok && out.value == 111; }
        law(k, first >= 0, found == 0, ok && n == entries.len && t.size == n); k += 1;
    } } }
}
