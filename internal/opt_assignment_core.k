namespace opt_assignment_core;

import std;

recursive fn dfs_assign(costs: const i64[:], n: i64, row: i64, used_mask: i64, cur_cost: i64, cur_perm: i64[:], best_found: bool&, best_cost: i64&, best_perm: i64[:]) {
    if row == n {
        if !best_found || cur_cost < best_cost {
            best_found = true;
            best_cost = cur_cost;
            for i in 0..n { best_perm[i] = cur_perm[i]; }
        }
        return;
    }
    for col in 0..n {
        if ((used_mask >> col) & 1) == 0 {
            cur_perm[row] = col;
            dfs_assign(costs, n, row + 1, used_mask | (1 << col), cur_cost + costs[row * n + col], cur_perm, best_found, best_cost, best_perm);
        }
    }
}
