import std;
import wasm_cache from "..";

fn main() {
    var c = wasm_cache::CompileCache { cap: 2, .. };
    let r1 = wasm_cache::cache_module(c, 1001, 1, 50);
    assert(r1.ok && !r1.hit && r1.artifact_id == 50);
    let hit = wasm_cache::cache_module(c, 1001, 1, 99);
    assert(hit.ok && hit.hit && hit.artifact_id == 50);
    let diff_v = wasm_cache::cache_module(c, 1001, 2, 60);
    assert(diff_v.ok && !diff_v.hit && diff_v.artifact_id == 60);

    let full = wasm_cache::cache_module(c, 2002, 1, 70);
    assert(!full.ok && full.rc == 2);
    assert(wasm_cache::cache_diagnostic(full.rc) == "compiled module cache full");
    let e1 = wasm_cache::cache_module(c, 0, 1, 50);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
