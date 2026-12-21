namespace iot_heartbeat;

import std;
import .internal.iot_heartbeat_core;

struct HeartbeatStatus {
    ok:         bool = false,
    rc:         i64  = 0,
    online:     bool = false,
    elapsed_ms: i64  = 0,
}

inline fn heartbeat_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "non_positive_heartbeat_timeout"; }
    return "clock_regression_detected";
}

inline fn mark_online(last_seen_ms: i64, now_ms: i64, timeout_ms: i64) -> HeartbeatStatus {
    if timeout_ms <= 0 {
        return HeartbeatStatus { ok: false, rc: 1, .. };
    }
    if now_ms < last_seen_ms || last_seen_ms < 0 {
        return HeartbeatStatus { ok: false, rc: 2, .. };
    }
    let elapsed = iot_heartbeat_core::elapsed_ms(now_ms, last_seen_ms);
    let online = elapsed <= timeout_ms;
    return HeartbeatStatus { ok: true, rc: 0, online: online, elapsed_ms: elapsed };
}
