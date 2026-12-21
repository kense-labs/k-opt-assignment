namespace opt_assignment;

import std;
import .internal.opt_assignment_core;

struct AssignResult {
    ok:         bool   = false,
    rc:         i64    = 0,
    n:          i64    = 0,
    total_cost: i64    = 0,
    match_col:  i64[4] = [0; 4],
}

inline fn assignment_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid assignment matrix order (1..4)"; }
    return "negative assignment cost unsupported";
}

inline fn assign(costs: const i64[:], n: i64) -> AssignResult {
    if n < 1 || n > 4 || costs.len != n * n {
        return AssignResult { ok: false, rc: 1, .. };
    }
    var cm: i64[16] = [0; 16];
    for i in 0..costs.len {
        let c = costs[i];
        if c < 0 { return AssignResult { ok: false, rc: 2, .. }; }
        cm[i & 15] = c;
    }
    var cur_perm:  i64[4] = [0; 4];
    var best_perm: i64[4] = [0; 4];
    var found = false;
    var best_cost: i64 = 0;
    opt_assignment_core::dfs_assign(cm, n, 0, 0, 0, cur_perm, found, best_cost, best_perm);
    var out = AssignResult { ok: true, rc: 0, n: n, total_cost: best_cost, .. };
    for i in 0..n { out.match_col[i & 3] = best_perm[i & 3]; }
    return out;
}
