namespace cache_loading;

import std;
import .internal.cache_loading_core;

struct LoadingCache {
    cap:    i64    = 4,
    len:    i64    = 0,
    cursor: i64    = 0,
    loads:  i64    = 0,
    keys:   i64[8] = [0; 8],
    vals:   i64[8] = [0; 8],
}

struct LoadReply {
    ok:         bool = false,
    rc:         i64  = 0,
    value:      i64  = 0,
    from_cache: bool = false,
}

fn loading_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid key or cache capacity";
}

fn load_once(c: LoadingCache&, key: i64) -> LoadReply {
    if key <= 0 || c.cap <= 0 || c.cap > 8 {
        return LoadReply { ok: false, rc: 1, value: 0, from_cache: false };
    }
    for i in 0..c.len {
        if c.keys[i] == key {
            return LoadReply { ok: true, rc: 0, value: c.vals[(i) & 7], from_cache: true };
        }
    }
    let v = cache_loading_core::compute_origin(key);
    c.loads += 1;
    if c.len < c.cap {
        c.keys[(c.len) & 7] = key;
        c.vals[(c.len) & 7] = v;
        c.len += 1;
    } else {
        let slot = c.cursor % c.cap;
        c.keys[(slot) & 7] = key;
        c.vals[(slot) & 7] = v;
        c.cursor += 1;
    }
    return LoadReply { ok: true, rc: 0, value: v, from_cache: false };
}
