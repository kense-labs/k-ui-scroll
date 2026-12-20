import std;
import ui_scroll from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vp_i in 0..2 {
        for ch_i in 0..3 {
            for cur_i in 0..2 {
                for del_i in 0..4 {
                    let vp = if vp_i == 0 { 0 } else { 100 };
                    let ch = if ch_i == 0 { -10 } else if ch_i == 1 { 80 } else { 240 };
                    let cur = if cur_i == 0 { 0 } else { 100 };
                    let del = if del_i == 0 { -120 } else if del_i == 1 { -20 } else if del_i == 2 { 50 } else { 200 };
                    let exp = vp > 0 && ch >= 0 && cur >= 0;
                    let r = ui_scroll::scroll_by(vp, ch, cur, del);
                    let max_off = if ch > vp { ch - vp } else { 0 };
                    let raw = cur + del;
                    let exp_off = if raw < 0 { 0 } else if raw > max_off { max_off } else { raw };
                    let post = if exp {
                        r.rc == 0 && r.offset == exp_off && r.max_offset == max_off && r.clamped == (exp_off != raw)
                    } else {
                        r.rc == 1 && r.offset == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
