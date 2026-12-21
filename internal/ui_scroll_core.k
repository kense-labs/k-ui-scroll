namespace ui_scroll_core;

inline fn max_offset(content_h: i64, viewport_h: i64) -> i64 {
    return if content_h > viewport_h { content_h - viewport_h } else { 0 };
}

inline fn clamp(v: i64, lo: i64, hi: i64) -> i64 {
    if v < lo { return lo; }
    if v > hi { return hi; }
    return v;
}
