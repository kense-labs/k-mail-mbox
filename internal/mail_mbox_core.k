namespace mail_mbox_core;
import std;

fn is_from_line(line: const u8[:]) -> bool {
    return line.len > 6 && line[..5] == "From ";
}

fn is_escaped_from(line: const u8[:]) -> bool {
    return line.len >= 6 && line[..6] == ">From ";
}
