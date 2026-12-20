namespace font_metrics_core;

fn line_box_height(ascent: i64, descent: i64, line_gap: i64) -> i64 {
    return ascent + descent + line_gap;
}
