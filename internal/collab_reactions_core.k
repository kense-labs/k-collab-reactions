namespace collab_reactions_core;

import std;

inline fn has_pair(us: const i64[:], es: const i64[:], n: i64, u: i64, e: i64) -> bool {
    let lim = if n < us.len { if n < es.len { n } else { es.len } } else if us.len < es.len { us.len } else { es.len };
    for i in 0..lim {
        if us[i] == u && es[i] == e { return true; }
    }
    return false;
}
