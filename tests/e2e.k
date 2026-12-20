import std;
import collab_reactions from "..";

fn main() {
    var rs = collab_reactions::ReactionSet { .. };
    assert(collab_reactions::react(rs, 1, 100).ok);
    let dup = collab_reactions::react(rs, 1, 100);
    assert(!dup.ok && dup.rc == 2 && rs.count == 1);
    assert(collab_reactions::reactions_diagnostic(dup.rc) == "duplicate_reaction_ignored");
    print("E2E OK");
}
