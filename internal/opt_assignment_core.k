namespace opt_assignment_core;

import std;

recursive fn dfs_assign(costs: const i64[16]&, n: i64, row: i64, used_mask: i64, cur_cost: i64, cur_perm: i64[4]&, best_found: bool&, best_cost: i64&, best_perm: i64[4]&) {
    if row == n {
        if !best_found || cur_cost < best_cost {
            best_found = true;
            best_cost = cur_cost;
            for i in 0..n { best_perm[i & 3] = cur_perm[i & 3]; }
        }
        return;
    }
    let rn = row * n;
    for col in 0..n {
        if ((used_mask >> col) & 1) == 0 {
            let next_cost = cur_cost + costs[(rn + col) & 15];
            if !best_found || next_cost < best_cost {
                cur_perm[row & 3] = col;
                dfs_assign(costs, n, row + 1, used_mask | (1 << col), next_cost, cur_perm, best_found, best_cost, best_perm);
            }
        }
    }
}
