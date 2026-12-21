namespace language_lemma_core;

import std;

inline fn ends_with_bytes(s: const u8[:], suf: const u8[:]) -> bool {
    if suf.len > s.len { return false; }
    let off = s.len - suf.len;
    for i in 0..suf.len {
        let k = off + i; if k < 0 || k >= s.len || s[k] != suf[i] { return false; }
    }
    return true;
}
