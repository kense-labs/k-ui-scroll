namespace ui_scroll;

import std;
import .internal.ui_scroll_core;

struct ScrollResult {
    ok:         bool = false,
    rc:         i64  = 0,
    offset:     i64  = 0,
    clamped:    bool = false,
    max_offset: i64  = 0,
}

inline fn scroll_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_scroll_bounds"; }
    return "unknown_error";
}

inline fn scroll_by(viewport_h: i64, content_h: i64, current: i64, delta: i64) -> ScrollResult {
    if viewport_h <= 0 || content_h < 0 || current < 0 {
        return ScrollResult { ok: false, rc: 1, .. };
    }
    let max_off = ui_scroll_core::max_offset(content_h, viewport_h);
    let raw = current + delta;
    let next = ui_scroll_core::clamp(raw, 0, max_off);
    return ScrollResult { ok: true, rc: 0, offset: next, clamped: next != raw, max_offset: max_off };
}
