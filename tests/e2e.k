import std;
import language_lemma from "..";

fn main() {
    let r1 = language_lemma::lemmatize("playing", 3);
    assert(r1.ok && r1.rule_id == 3 && r1.stem_len == 4);
    let r2 = language_lemma::lemmatize("went", 2);
    assert(r2.ok && r2.rule_id == 1 && r2.stem_len == 2);

    let bad = language_lemma::lemmatize("", 2);
    assert(!bad.ok && bad.rc == 1);
    assert(language_lemma::lemma_diagnostic(bad.rc) == "empty word or min_stem < 2");

    let r_ies = language_lemma::lemmatize("cities", 2);
    assert(r_ies.ok && r_ies.rule_id == 2 && r_ies.stem_len == 4);
    let r_ed = language_lemma::lemmatize("played", 2);
    assert(r_ed.ok && r_ed.rule_id == 4 && r_ed.stem_len == 4);
    let r_s = language_lemma::lemmatize("cats", 2);
    assert(r_s.ok && r_s.rule_id == 5 && r_s.stem_len == 3);
    let r_id = language_lemma::lemmatize("glass", 2);
    assert(r_id.ok && r_id.rule_id == 0 && r_id.stem_len == 5);
    assert(language_lemma::lemma_diagnostic(0) == "ok");
    print("E2E OK");
}
