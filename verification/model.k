import std;
import font_metrics from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt_i in 0..4 {
        for tr_i in 0..3 {
            for adv_i in 0..2 {
                let cnt = if cnt_i == 0 { -1 } else if cnt_i == 1 { 0 } else if cnt_i == 2 { 1 } else { 4 };
                let tr = if tr_i == 0 { -1 } else if tr_i == 1 { 0 } else { 2 };
                let adv = if adv_i == 0 { 0 } else { 10 };
                let exp = cnt >= 0 && tr >= 0 && adv > 0;
                let r = font_metrics::measure_run(cnt, adv, tr, 12, 4, 2);
                let ew = if cnt <= 0 { 0 } else { cnt * adv + (cnt - 1) * tr };
                let post = if exp {
                    r.rc == 0 && r.width == ew && r.line_height == 18 && r.baseline == 12
                } else {
                    r.rc == 1 && r.line_height == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
