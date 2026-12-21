namespace language_lemma;

import std;
import .internal.language_lemma_core;

struct LemmaResult {
    ok:       bool = false,
    rc:       i64  = 0,
    stem_len: i64  = 0,
    rule_id:  i64  = 0, // 0=identity, 1=irregular, 2=-ies, 3=-ing, 4=-ed, 5=-s
}

inline fn lemma_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty word or min_stem < 2";
}

inline fn lemmatize(word: const u8[:], min_stem: i64) -> LemmaResult {
    if word.len == 0 || min_stem < 2 {
        return LemmaResult { ok: false, rc: 1, .. };
    }
    if word == "went" || word == "better" || word == "mice" {
        let sl: i64 = if word == "went" { 2 } else if word == "better" { 4 } else { 5 };
        return LemmaResult { ok: true, rc: 0, stem_len: sl, rule_id: 1 };
    }
    if word.len >= min_stem + 3 && language_lemma_core::ends_with_bytes(word, "ies") {
        return LemmaResult { ok: true, rc: 0, stem_len: word.len - 2, rule_id: 2 };
    }
    if word.len >= min_stem + 3 && language_lemma_core::ends_with_bytes(word, "ing") {
        return LemmaResult { ok: true, rc: 0, stem_len: word.len - 3, rule_id: 3 };
    }
    if word.len >= min_stem + 2 && language_lemma_core::ends_with_bytes(word, "ed") {
        return LemmaResult { ok: true, rc: 0, stem_len: word.len - 2, rule_id: 4 };
    }
    if word.len >= min_stem + 1 && language_lemma_core::ends_with_bytes(word, "s") && !language_lemma_core::ends_with_bytes(word, "ss") {
        return LemmaResult { ok: true, rc: 0, stem_len: word.len - 1, rule_id: 5 };
    }
    return LemmaResult { ok: true, rc: 0, stem_len: word.len, rule_id: 0 };
}
