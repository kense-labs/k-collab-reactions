namespace collab_reactions_core;

import std;

fn has_pair(us: const i64[:], es: const i64[:], n: i64, u: i64, e: i64) -> bool {
    for i in 0..n {
        if us[i] == u && es[i] == e { return true; }
    }
    return false;
}
