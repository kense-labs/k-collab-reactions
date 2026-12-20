import std;
import collab_reactions from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let us: const i64[4] = [0, 1, 2, 3];
    let es: const i64[4] = [0, 10, 20, 30];
    for ui in 0..4 {
        for ei in 0..4 {
            var rs = collab_reactions::ReactionSet { count: 1, .. };
            rs.users[0] = 1; rs.emojis[0] = 10;
            let dup = us[ui] == 1 && es[ei] == 10;
            let exp = us[ui] > 0 && es[ei] > 0 && !dup;
            let r = collab_reactions::react(rs, us[ui], es[ei]);
            let post = if exp { r.rc == 0 && rs.count == 2 } else { r.rc > 0 && rs.count == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
