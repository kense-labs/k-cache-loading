import std;
import cache_loading from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 1..3 {
        for has_k1 in 0..2 {
            for key in 0..4 {
                var c = cache_loading::LoadingCache { cap: cap, .. };
                if has_k1 == 1 {
                    c.keys[0] = 1; c.vals[0] = 13; c.len = 1;
                }
                let exp = key > 0;
                let hit = exp && has_k1 == 1 && key == 1;
                let wv = if exp { key * 10 + 3 } else { 0 };
                let r = cache_loading::load_once(c, key);
                let post = if exp {
                    r.rc == 0 && r.value == wv && r.from_cache == hit && c.loads == (if hit { 0 } else { 1 }) && c.len <= cap
                } else {
                    r.rc > 0 && c.loads == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
