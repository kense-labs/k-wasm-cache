namespace wasm_cache;

import std;
import .internal.wasm_cache_core;

struct CompileCache {
    cap:          i64    = 4,
    count:        i64    = 0,
    hashes:       i64[8] = [0; 8],
    abi_vers:     i64[8] = [0; 8],
    artifact_ids: i64[8] = [0; 8],
}

struct CacheResult {
    ok:          bool = false,
    rc:          i64  = 0,
    hit:         bool = false,
    artifact_id: i64  = 0,
}

fn cache_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid module hash or engine ABI version"; }
    return "compiled module cache full";
}

fn cache_module(c: CompileCache&, mod_hash: i64, abi_ver: i64, artifact_id: i64) -> CacheResult {
    if !wasm_cache_core::valid_entry(mod_hash, abi_ver) || artifact_id <= 0 {
        return CacheResult { ok: false, rc: 1, .. };
    }
    for i in 0..c.count {
        if c.hashes[i] == mod_hash && c.abi_vers[i] == abi_ver {
            return CacheResult { ok: true, rc: 0, hit: true, artifact_id: c.artifact_ids[(i) & 7] };
        }
    }
    if c.count >= c.cap {
        return CacheResult { ok: false, rc: 2, .. };
    }
    let idx = c.count;
    c.hashes[(idx) & 7] = mod_hash;
    c.abi_vers[(idx) & 7] = abi_ver;
    c.artifact_ids[(idx) & 7] = artifact_id;
    c.count += 1;
    return CacheResult { ok: true, rc: 0, hit: false, artifact_id: artifact_id };
}
