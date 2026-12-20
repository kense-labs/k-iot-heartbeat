import std;
import iot_heartbeat from "..";

fn main() {
    let on = iot_heartbeat::mark_online(1000, 1500, 500);
    assert(on.ok && on.online && on.elapsed_ms == 500);
    let off = iot_heartbeat::mark_online(1000, 1501, 500);
    assert(off.ok && !off.online);

    let bad = iot_heartbeat::mark_online(1000, 900, 500);
    assert(!bad.ok && bad.rc == 2);
    assert(iot_heartbeat::heartbeat_diagnostic(bad.rc) == "clock_regression_detected");

    let b1 = iot_heartbeat::mark_online(1000, 1500, 0);
    assert(!b1.ok && b1.rc == 1);
    assert(iot_heartbeat::heartbeat_diagnostic(0) == "ok");
    assert(iot_heartbeat::heartbeat_diagnostic(1) == "non_positive_heartbeat_timeout");
    print("E2E OK");
}
