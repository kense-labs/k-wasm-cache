namespace wasm_cache_core;

import std;

inline fn valid_entry(mod_hash: i64, abi_ver: i64) -> bool {
    return mod_hash > 0 && abi_ver > 0;
}
