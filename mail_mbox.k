namespace mail_mbox;
import std;
import .internal.mail_mbox_core;

struct MboxSummary {
    ok:                 bool = false,
    rc:                 i64  = 0,
    messages:           i64  = 0,
    escaped_from_lines: i64  = 0,
}

inline fn mbox_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_max_messages"; }
    if rc == 2 { return "missing_initial_from_envelope"; }
    if rc == 3 { return "mbox_message_limit_exceeded"; }
    return "unknown_mbox_error";
}

inline fn scan_mailbox(raw: const u8[:], max_msgs: i64) -> MboxSummary {
    if max_msgs < 1 {
        return MboxSummary { ok: false, rc: 1, .. };
    }
    if raw.len == 0 {
        return MboxSummary { ok: true, rc: 0, messages: 0, escaped_from_lines: 0 };
    }
    var msg_count: i64 = 0;
    var esc_cnt:   i64 = 0;
    var start:     i64 = 0;
    for i in 0..raw.len + 1 {
        if i == raw.len || raw[i] == 10 {
            var end = i;
            if end > start && raw[end - 1] == 13 { end -= 1; }
            let line = mail_mbox_core::_k_sub(raw[..], start, end);
            if mail_mbox_core::is_from_line(line) {
                if msg_count >= max_msgs {
                    return MboxSummary { ok: false, rc: 3, messages: msg_count, escaped_from_lines: esc_cnt };
                }
                msg_count += 1;
            } else {
                if msg_count == 0 && line.len > 0 {
                    return MboxSummary { ok: false, rc: 2, .. };
                }
                if mail_mbox_core::is_escaped_from(line) { esc_cnt += 1; }
            }
            start = i + 1;
        }
    }
    return MboxSummary { ok: true, rc: 0, messages: msg_count, escaped_from_lines: esc_cnt };
}
