import std;
import language_lemma from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ms in 1..4 {
        for wi in 0..4 {
            let w = if wi == 0 { "" } else if wi == 1 { "dogs" } else if wi == 2 { "playing" } else { "as" };
            let res = language_lemma::lemmatize(w, ms);
            let expected = wi > 0 && ms >= 2;
            let post = if expected {
                res.rc == 0 && res.stem_len >= 1 && res.stem_len <= w.len
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
