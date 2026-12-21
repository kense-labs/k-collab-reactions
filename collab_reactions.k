namespace collab_reactions;

import std;
import .internal.collab_reactions_core;

struct ReactionSet {
    count:  i64     = 0,
    users:  i64[16] = [0; 16],
    emojis: i64[16] = [0; 16],
}

struct ReactResult {
    ok:              bool = false,
    rc:              i64  = 0,
    total_reactions: i64  = 0,
}

inline fn reactions_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_user_or_emoji_id"; }
    if rc == 2 { return "duplicate_reaction_ignored"; }
    return "reaction_set_full";
}

inline fn react(st: ReactionSet&, uid: i64, emoji: i64) -> ReactResult {
    if uid <= 0 || emoji <= 0 {
        return ReactResult { ok: false, rc: 1, total_reactions: st.count };
    }
    if collab_reactions_core::has_pair(st.users[..], st.emojis[..], st.count, uid, emoji) {
        return ReactResult { ok: false, rc: 2, total_reactions: st.count };
    }
    if st.count >= 16 {
        return ReactResult { ok: false, rc: 3, total_reactions: st.count };
    }
    let ci = st.count & 15;
    st.users[ci] = uid;
    st.emojis[ci] = emoji;
    st.count += 1;
    return ReactResult { ok: true, rc: 0, total_reactions: st.count };
}
