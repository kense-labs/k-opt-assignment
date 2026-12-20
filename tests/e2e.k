import std;
import opt_assignment from "..";

fn main() {
    let c = [9, 2, 7, 6, 4, 3, 5, 8, 1];
    let r = opt_assignment::assign(c[..], 3);
    assert(r.ok && r.total_cost == 9);

    let bad = opt_assignment::assign(c[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_assignment::assignment_diagnostic(bad.rc) == "invalid assignment matrix order (1..4)");

    let c4 = [1, 9, 9, 9, 9, 2, 9, 9, 9, 9, 3, 9, 9, 9, 9, 4];
    let r4 = opt_assignment::assign(c4[..], 4);
    assert(r4.ok && r4.total_cost == 10 && r4.match_col[3] == 3);

    let neg_c = [-1];
    let b2 = opt_assignment::assign(neg_c[..], 1);
    assert(!b2.ok && b2.rc == 2);
    assert(opt_assignment::assignment_diagnostic(0) == "ok");
    assert(opt_assignment::assignment_diagnostic(2) == "negative assignment cost unsupported");
    print("E2E OK");
}
