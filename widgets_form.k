namespace widgets_form;
import std;
struct Field { enabled: bool = true, required: bool = false, }
struct Form { focus: i64 = -1, invalid: i64 = -1, submits: i64 = 0, }
inline fn form_diagnostic(rc: i64) -> const u8[:] {
    if rc == -1 { return "invalid form"; } if rc == -2 { return "missing label"; } if rc == -3 { return "unknown key"; } if rc == -4 { return "counter exhausted"; }
    if rc == 1 { return "focus changed"; } if rc == 2 { return "submitted"; } if rc == 3 { return "required"; } return "idle";
}
inline fn announce(labels: const u8[:][:], form: Form, out: u8[>..]&) -> bool {
    if form.focus < 0 || form.focus >= labels.len { return false; }
    out.append(labels[form.focus]); if form.focus == form.invalid { out.append(" (required)"); } return true;
}
inline fn validate_form(fields: const Field[:], labels: const u8[:][:], values: const u8[:][:], enabled: bool, top: i64, rows: i64, key: const u8[:], form: Form&) -> i64 {
    let n = fields.len;
    if n > 256 || labels.len != n || values.len != n || top < 0 || top > n || rows < 0 || rows > 256 || form.focus < -1 || form.focus >= n || form.submits < 0 { return -1; }
    if key != "Tab" && key != "Shift+Tab" && key != "Enter" && key != "Refresh" { return -3; }
    for i in n { if trim(labels[i]).len == 0 { return -2; } }
    let end = min(n, top + rows);
    var focus = form.focus;
    if !enabled || focus < top || focus >= end || !fields[focus].enabled { focus = -1; }
    var invalid = -1;
    if enabled { for i in n { if fields[i].enabled && fields[i].required && trim(values[i]).len == 0 { invalid = i; break; } } }
    var event = 0;
    if enabled && (key == "Tab" || key == "Shift+Tab") {
        let back = key == "Shift+Tab";
        var cursor = focus; if cursor < 0 { cursor = if back { end } else { top - 1 }; }
        for i in end - top {
            if back { cursor -= 1; if cursor < top { cursor = end - 1; } } else { cursor += 1; if cursor >= end { cursor = top; } }
            if fields[cursor].enabled { focus = cursor; break; }
        }
    }
    if key == "Enter" && focus >= 0 {
        if invalid >= 0 { event = 3; if invalid >= top && invalid < end { focus = invalid; } }
        else { if form.submits == 9223372036854775807 { return -4; } form.submits += 1; event = 2; }
    }
    if event == 0 && focus != form.focus { event = 1; }
    form.focus = focus; form.invalid = invalid; return event;
}
