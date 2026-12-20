import std;
import opt_assignment from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 2, 4];
    for ni in 0..4 {
        let n = ns[ni];
        for neg in 0..2 {
            let nn = if n < 1 { 1 } else { n };
            var c: i64[>..] = [];
            for r in 0..nn {
                for col in 0..nn {
                    if neg == 1 && r == 0 && col == 0 {
                        c.push(-1);
                    } else if r == col {
                        c.push(1);
                    } else {
                        c.push(5);
                    }
                }
            }
            let res = opt_assignment::assign(c[..], n);
            let expected = n >= 1 && n <= 4 && neg == 0;
            let post = if expected {
                res.rc == 0 && res.total_cost == n
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
