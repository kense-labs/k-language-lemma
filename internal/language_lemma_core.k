namespace language_lemma_core;

import std;

fn ends_with_bytes(s: const u8[:], suf: const u8[:]) -> bool {
    if suf.len > s.len { return false; }
    let off = s.len - suf.len;
    for i in 0..suf.len {
        if s[off + i] != suf[i] { return false; }
    }
    return true;
}
