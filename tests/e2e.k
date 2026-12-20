import std;
import widgets_form from "..";
fn main() {
    var fields = [widgets_form::Field { .. }, widgets_form::Field { enabled: false, .. }, widgets_form::Field { required: true, .. }];
    let labels = ["name", "color", "email"]; let empty = ["Joe", "", " "]; let valid = ["Joe", "", "a@b"];
    var a = widgets_form::Form { .. }; var b = widgets_form::Form { .. };
    assert(widgets_form::validate_form(fields[..], labels[..], empty[..], true, 0, 3, "Tab", a) == 1 && a.focus == 0);
    assert(widgets_form::validate_form(fields[..], labels[..], empty[..], true, 0, 2, "Enter", a) == 3 && a.focus == 0 && a.invalid == 2);
    assert(widgets_form::validate_form(fields[..], labels[..], empty[..], true, 0, 3, "Shift+Tab", a) == 1 && a.focus == 2);
    var spoken = str(""); assert(widgets_form::announce(labels[..], a, spoken) && spoken[..] == "email (required)");
    assert(widgets_form::validate_form(fields[..], labels[..], valid[..], true, 0, 3, "Enter", a) == 2 && a.submits == 1);
    assert(widgets_form::validate_form(fields[..], labels[..], valid[..], false, 0, 3, "Enter", a) == 1 && a.submits == 1 && a.focus == -1);
    assert(widgets_form::validate_form(fields[..], labels[..], valid[..], true, 1, 2, "Tab", b) == 1 && b.focus == 2);
    fields[2].enabled = false;
    assert(widgets_form::validate_form(fields[..], labels[..], valid[..], true, 1, 2, "Enter", b) == 1 && b.submits == 0);
    assert(widgets_form::form_diagnostic(widgets_form::validate_form(fields[..], labels[..], valid[..], true, 1, -1, "Enter", a)) == "invalid form" && a.submits == 1);
    assert(widgets_form::form_diagnostic(1) == "focus changed" && widgets_form::form_diagnostic(2) == "submitted" && widgets_form::form_diagnostic(3) == "required" && widgets_form::form_diagnostic(0) == "idle");
    print("E2E OK");
}
