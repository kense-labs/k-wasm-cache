import std;
import wasm_cache from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pre in 0..3 {
        for mh in 0..3 {
            for ver in 1..3 {
                var c = wasm_cache::CompileCache { cap: 2, .. };
                if pre >= 1 { let _ = wasm_cache::cache_module(c, 1, 1, 10); }
                if pre >= 2 { let _ = wasm_cache::cache_module(c, 2, 1, 20); }
                let is_hit = (pre >= 1 && mh == 1 && ver == 1) || (pre >= 2 && mh == 2 && ver == 1);
                let exp = mh > 0 && (is_hit || pre < 2);
                let r = wasm_cache::cache_module(c, mh, ver, 99);
                let post = if exp {
                    r.rc == 0 && r.hit == is_hit && c.count == (if is_hit { pre } else { pre + 1 })
                } else {
                    r.rc > 0 && c.count == pre
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
