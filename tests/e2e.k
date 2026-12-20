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
    print("E2E OK");
}
