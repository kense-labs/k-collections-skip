import std;
import collections_skip from "..";
fn check(t: collections_skip::List&, ref: const i64[:]) {
    var items: collections_skip::Pair[>..] = []; collections_skip::entries(t, items);
    var n = 0; for i in ref.len { if ref[i] != 0 { assert(items[n].key == i && items[n].value == ref[i]); n += 1; } }
    assert(n == collections_skip::len(t) && items.len == n);
    for level in 24 { var id = t.nodes[0].next[level]; var prior = -1;
        while id >= 0 { let node = t.nodes[id]; assert(node.item.key > prior && ref[node.item.key] == node.item.value && node.levels > level); prior = node.item.key; id = node.next[level]; } }
}
fn main() {
    var t = collections_skip::List { .. }; var ref: i64[257] = [0; 257]; var p = collections_skip::Pair { value: 9, .. }; var v: i64 = 0;
    assert(collections_skip::is_empty(t) && !collections_skip::min_pair(t, p) && !collections_skip::contains(t, 1));
    assert(collections_skip::skip_diagnostic(collections_skip::lower_bound(t, 1, p)) == "not found" && p.value == 9);
    for pass in 2 {
        for i in 257 { let key = i * 109 % 257; ref[key] = i + 1; assert(collections_skip::put(t, key, i + 1) == 0); check(t, ref[..]); }
        assert(t.nodes.len == 258 && collections_skip::put(t, 1, 2) == 2); ref[1] = 2; check(t, ref[..]);
        assert(collections_skip::contains(t, 1) && collections_skip::get(t, 1, v) && v == 2 && !collections_skip::get(t, 9999, v));
        assert(collections_skip::min_pair(t, p) && p.key == 0);
        for i in 257 { let key = i * 71 % 257; ref[key] = 0; assert(collections_skip::erase(t, key) == 0 && collections_skip::erase(t, key) == 1); check(t, ref[..]); }
    }
    var b = collections_skip::List { .. }; assert(collections_skip::put(b, -9, 1) == 0 && collections_skip::lower_bound(b, -10, p) == 0 && p.key == -9 && t.size == 0);
    collections_skip::clear(b);
    assert(collections_skip::is_empty(b) && collections_skip::len(b) == 0);
    print("E2E OK");
}
