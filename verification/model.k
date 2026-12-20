import std;
import mail_mbox from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let boxes = [
        "",
        "From a@k Mon\nhi\n",
        "From a@k Mon\n>From x\nFrom b@k Tue\nhi\n",
        "NoFromHeader\n",
    ];
    let cnts = [0, 1, 2, -1];
    for bi in 4 {
        for lim in 1..4 {
            let r = mail_mbox::scan_mailbox(boxes[bi], lim);
            let exp = cnts[bi] >= 0 && cnts[bi] <= lim;
            let post = if exp {
                r.rc == 0 && r.messages == cnts[bi]
            } else {
                r.rc != 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
