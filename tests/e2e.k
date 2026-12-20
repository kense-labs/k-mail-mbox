import std;
import mail_mbox from "..";

fn main() {
    // 01: scan 2-message mbox with >From escaping
    let box = "From a@k.io Mon\nSubject: 1\n\n>From body\nFrom b@k.io Tue\nSubject: 2\n\nHi\n";
    let r1 = mail_mbox::scan_mailbox(box, 5);
    assert(r1.ok && r1.messages == 2 && r1.escaped_from_lines == 1);

    // 02: diagnostics for missing initial From_, limit exceeded, invalid max_msgs
    let e1 = mail_mbox::scan_mailbox("Subject: orphan\n\nHi", 5);
    assert(!e1.ok && e1.rc == 2 && mail_mbox::mbox_diagnostic(e1.rc) == "missing_initial_from_envelope");
    let e2 = mail_mbox::scan_mailbox(box, 1);
    assert(!e2.ok && e2.rc == 3 && mail_mbox::mbox_diagnostic(e2.rc) == "mbox_message_limit_exceeded");
    let e3 = mail_mbox::scan_mailbox(box, 0);
    assert(!e3.ok && e3.rc == 1 && mail_mbox::mbox_diagnostic(e3.rc) == "invalid_max_messages");

    // 03: empty archive
    let r0 = mail_mbox::scan_mailbox("", 1);
    assert(r0.ok && r0.messages == 0);
    // diagnostic coverage
    assert(mail_mbox::mbox_diagnostic(0) == "ok");
    assert(mail_mbox::mbox_diagnostic(1) == "invalid_max_messages");
    assert(mail_mbox::mbox_diagnostic(2) == "missing_initial_from_envelope");
    assert(mail_mbox::mbox_diagnostic(3) == "mbox_message_limit_exceeded");
    assert(mail_mbox::mbox_diagnostic(99) == "unknown_mbox_error");
    assert(mail_mbox::mbox_diagnostic(-1) == "unknown_mbox_error");
    print("E2E OK");
}
