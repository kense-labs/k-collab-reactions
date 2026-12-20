import std;
import collab_reactions from "..";

fn main() {
    var rs = collab_reactions::ReactionSet { .. };
    assert(collab_reactions::react(rs, 1, 100).ok);
    let dup = collab_reactions::react(rs, 1, 100);
    assert(!dup.ok && dup.rc == 2 && rs.count == 1);
    assert(collab_reactions::reactions_diagnostic(dup.rc) == "duplicate_reaction_ignored");

    let b1 = collab_reactions::react(rs, 0, 100);
    assert(!b1.ok && b1.rc == 1);
    for k in 2..17 {
        assert(collab_reactions::react(rs, k, 100).ok);
    }
    let b3 = collab_reactions::react(rs, 99, 100);
    assert(!b3.ok && b3.rc == 3);
    assert(collab_reactions::reactions_diagnostic(0) == "ok");
    assert(collab_reactions::reactions_diagnostic(1) == "invalid_user_or_emoji_id");
    assert(collab_reactions::reactions_diagnostic(3) == "reaction_set_full");
    print("E2E OK");
}
