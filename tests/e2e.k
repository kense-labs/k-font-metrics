import std;
import font_metrics from "..";

fn main() {
    let r = font_metrics::measure_run(5, 8, 2, 12, 4, 2);
    assert(r.ok && r.width == 48 && r.line_height == 18 && r.baseline == 12);

    let bad = font_metrics::measure_run(5, 0, 1, 12, 4, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(font_metrics::metrics_diagnostic(bad.rc) == "invalid_font_metrics");

    let empty = font_metrics::measure_run(0, 8, 2, 12, 4, 2);
    assert(empty.ok && empty.width == 0 && empty.line_height == 18);
    assert(font_metrics::metrics_diagnostic(0) == "ok");
    assert(font_metrics::metrics_diagnostic(1) == "invalid_font_metrics");
    assert(font_metrics::metrics_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
