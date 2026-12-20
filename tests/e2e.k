import std;
import cache_loading from "..";

fn main() {
    var c = cache_loading::LoadingCache { cap: 2, .. };
    let r1 = cache_loading::load_once(c, 5);
    assert(r1.ok && !r1.from_cache && r1.value == 53 && c.loads == 1);
    let r2 = cache_loading::load_once(c, 5);
    assert(r2.ok && r2.from_cache && r2.value == 53 && c.loads == 1);

    let bad = cache_loading::load_once(c, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_loading::loading_diagnostic(bad.rc) == "invalid key or cache capacity");
    // edge coverage
    assert(cache_loading::load_once(c, 6).ok);
    let r3 = cache_loading::load_once(c, 7);
    assert(r3.ok && !r3.from_cache && c.cursor == 1 && c.len == 2);
    print("E2E OK");
}
