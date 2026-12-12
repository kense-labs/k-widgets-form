import std;
import widgets_form from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for flags in 16 { for top in 3 { for rows in 3 { for idx in 3 {
        let fields = [widgets_form::Field { enabled: (flags & 2) != 0, .. }, widgets_form::Field { enabled: (flags & 4) != 0, required: (flags & 8) != 0, .. }];
        let labels = ["a", "b"]; let values = ["x", ""];
        var a = widgets_form::Form { focus: idx - 1, submits: 5, .. };
        let rc = widgets_form::validate_form(fields[..], labels[..], values[..], (flags & 1) != 0, top, rows, "Enter", a);
        let visible = (idx == 1 && top == 0 && rows >= 1 && (flags & 3) == 3) || (idx == 2 && top < 2 && top + rows >= 2 && (flags & 5) == 5);
        let missing = (flags & 12) == 12;
        let want = visible && !missing;
        let expected = if !visible { -1 } else { if missing && top + rows >= 2 { 1 } else { idx - 1 } };
        law(k, want, rc == 2, a.submits == (if want { 6 } else { 5 }) && a.focus == expected && (rc == 3) == (visible && missing)); k += 1;
    } } } }
}
