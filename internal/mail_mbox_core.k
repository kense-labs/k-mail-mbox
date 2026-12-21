namespace mail_mbox_core;
import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn is_from_line(line: const u8[:]) -> bool {
    return line.len > 6 && line[..5] == "From ";
}

inline fn is_escaped_from(line: const u8[:]) -> bool {
    return line.len >= 6 && line[..6] == ">From ";
}
