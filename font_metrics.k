namespace font_metrics;

import std;
import .internal.font_metrics_core;

struct RunMetrics {
    ok:          bool = false,
    rc:          i64  = 0,
    width:       i64  = 0,
    line_height: i64  = 0,
    baseline:    i64  = 0,
}

inline fn metrics_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_font_metrics"; }
    return "unknown_error";
}

inline fn measure_run(count: i64, adv: i64, tracking: i64, ascent: i64, descent: i64, line_gap: i64) -> RunMetrics {
    if count < 0 || adv <= 0 || tracking < 0 || ascent <= 0 || descent < 0 || line_gap < 0 {
        return RunMetrics { ok: false, rc: 1, .. };
    }
    let lh = font_metrics_core::line_box_height(ascent, descent, line_gap);
    if count == 0 {
        return RunMetrics { ok: true, rc: 0, width: 0, line_height: lh, baseline: ascent };
    }
    let width = count * adv + (count - 1) * tracking;
    return RunMetrics { ok: true, rc: 0, width: width, line_height: lh, baseline: ascent };
}
