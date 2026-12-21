namespace iot_heartbeat_core;

import std;

inline fn elapsed_ms(now_ms: i64, last_seen_ms: i64) -> i64 {
    return now_ms - last_seen_ms;
}
