import std;
import iot_heartbeat from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tos:  const i64[2] = [0, 500];
    let nows: const i64[8] = [900, 999, 1000, 1200, 1500, 1501, 2000, 5000];
    for ti in 0..2 {
        for ni in 0..8 {
            let exp = tos[ti] > 0 && nows[ni] >= 1000;
            let r = iot_heartbeat::mark_online(1000, nows[ni], tos[ti]);
            let won = (nows[ni] - 1000) <= tos[ti];
            let post = if exp { r.rc == 0 && r.online == won && r.elapsed_ms == nows[ni] - 1000 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
