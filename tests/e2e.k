import std;
import ui_scroll from "..";

fn main() {
    let r = ui_scroll::scroll_by(100, 350, 200, 80);
    assert(r.ok && r.offset == 250 && r.clamped && r.max_offset == 250);

    let e = ui_scroll::scroll_by(0, 200, 0, 10);
    assert(!e.ok && e.rc == 1);
    assert(ui_scroll::scroll_diagnostic(e.rc) == "invalid_scroll_bounds");

    let r2 = ui_scroll::scroll_by(100, 60, 0, 40);
    assert(r2.ok && r2.offset == 0 && r2.max_offset == 0 && r2.clamped);
    assert(ui_scroll::scroll_diagnostic(0) == "ok");
    assert(ui_scroll::scroll_diagnostic(1) == "invalid_scroll_bounds");
    assert(ui_scroll::scroll_diagnostic(99) == "unknown_error");
    let cov_mid = ui_scroll::scroll_by(100, 350, 50, 40);
    assert(cov_mid.ok && cov_mid.offset == 90 && !cov_mid.clamped);
    print("E2E OK");
}
