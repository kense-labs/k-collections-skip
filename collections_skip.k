namespace collections_skip;
import std;
struct Pair { key: i64 = 0, value: i64 = 0 }
struct Node { item: Pair = Pair { .. }, levels: i64 = 1, next: i64[24] = [-1; 24] }
struct List { size: i64 = 0, free: i64 = -1, nodes: Node[>..] = [] }
struct Path { prev: i64[24] = [0; 24] }
inline fn skip_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "not found"; } return "updated"; }
inline fn locate(t: List&, key: i64, path: Path&) -> i64 {
    if t.nodes.len == 0 { return -1; }
    var id = 0; var level = 24;
    while level > 0 {
        level -= 1;
        var next = if id >= 0 && id < t.nodes.len { t.nodes[id].next[level] } else { -1 };
        while next >= 0 && next < t.nodes.len && t.nodes[next].item.key < key { id = next; next = t.nodes[id].next[level]; }
        path.prev[level] = id;
    }
    return if id >= 0 && id < t.nodes.len { t.nodes[id].next[0] } else { -1 };
}
inline fn lower_bound(t: List&, key: i64, out: Pair&) -> i64 {
    if t.nodes.len == 0 { return 1; }
    var id = 0; var level = 24;
    while level > 0 {
        level -= 1;
        var next = if id >= 0 && id < t.nodes.len { t.nodes[id].next[level] } else { -1 };
        while next >= 0 && next < t.nodes.len && key > t.nodes[next].item.key { id = next; next = t.nodes[id].next[level]; }
    }
    let found = if id >= 0 && id < t.nodes.len { t.nodes[id].next[0] } else { -1 };
    if found < 0 || found >= t.nodes.len { return 1; }
    out.key = t.nodes[found].item.key; out.value = t.nodes[found].item.value; return 0;
}
inline fn put(t: List&, key: i64, value: i64) -> i64 {
    if t.nodes.len == 0 { t.nodes.push(Node { levels: 24, .. }); }
    var path = Path { .. }; let at = locate(t, key, path);
    if at >= 0 && at < t.nodes.len && t.nodes[at].item.key == key { t.nodes[at].item.value = value; return 2; }
    var h = hash(key); var levels = 1; while levels < 24 && (h & 1) == 0 { h = h >> 1; levels += 1; }
    var id = t.free; let node = Node { item: Pair { key: key, value: value }, levels: levels, .. };
    if id < 0 || id >= t.nodes.len { id = t.nodes.len; t.nodes.push(node); } else { t.free = t.nodes[id].next[0]; t.nodes[id] = node; }
    let lim = if levels > 24 { 24 } else { levels };
    for level in lim {
        let prev = path.prev[level];
        if prev >= 0 && prev < t.nodes.len && id >= 0 && id < t.nodes.len {
            let next = t.nodes[prev].next[level];
            t.nodes[id].next[level] = next; t.nodes[prev].next[level] = id;
        }
    }
    t.size += 1; return 0;
}
inline fn erase(t: List&, key: i64) -> i64 {
    var path = Path { .. }; let id = locate(t, key, path);
    if id < 0 || id >= t.nodes.len || t.nodes[id].item.key != key { return 1; }
    let lim = if t.nodes[id].levels < 0 { 0 } else if t.nodes[id].levels > 24 { 24 } else { t.nodes[id].levels };
    for level in lim {
        let next = t.nodes[id].next[level];
        let prev = path.prev[level];
        if prev >= 0 && prev < t.nodes.len { t.nodes[prev].next[level] = next; }
    }
    t.nodes[id].next[0] = t.free; t.free = id; t.size -= 1; return 0;
}
inline fn entries(t: List&, out: Pair[>..]&) {
    if t.nodes.len == 0 { return; }
    var id = t.nodes[0].next[0];
    while id >= 0 && id < t.nodes.len { out.push(t.nodes[id].item); id = t.nodes[id].next[0]; }
}
inline fn get(t: List&, key: i64, out: i64&) -> bool {
    var p = Pair { .. };
    if lower_bound(t, key, p) == 0 && p.key == key { out = p.value; return true; }
    return false;
}
inline fn contains(t: List&, key: i64) -> bool {
    var p = Pair { .. };
    return lower_bound(t, key, p) == 0 && p.key == key;
}
inline fn min_pair(t: List&, out: Pair&) -> bool {
    if t.nodes.len == 0 { return false; }
    let id = t.nodes[0].next[0];
    if id < 0 || id >= t.nodes.len { return false; }
    out = t.nodes[id].item;
    return true;
}
inline fn len(t: List&) -> i64 { return t.size; }
inline fn is_empty(t: List&) -> bool { return t.size == 0; }
inline fn clear(t: List&) { t.size = 0; t.free = -1; t.nodes = []; }
