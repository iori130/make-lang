# timer.mk - MAKE 1.3.0 Official Timer Package

let _timer_start_ms = __now_ms()
let _timer_lap_ms = _timer_start_ms

func timer_start() {
    let _timer_start_ms = __now_ms()
    let _timer_lap_ms = _timer_start_ms
}

func timer_elapsed() {
    return (__now_ms() - _timer_start_ms) / 1000
}

func timer_elapsed_ms() {
    return __now_ms() - _timer_start_ms
}

func timer_now() {
    let elapsed = timer_elapsed()
    print("⏱️ 経過時間: " + elapsed + " 秒")
    return elapsed
}

func timer_lap() {
    let now = __now_ms()
    let lap_sec = (now - _timer_lap_ms) / 1000
    let total_sec = (now - _timer_start_ms) / 1000
    let _timer_lap_ms = now
    print("🚩 ラップ: " + lap_sec + " 秒 (累計: " + total_sec + " 秒)")
    return lap_sec
}

func timer_countdown(sec) {
    if sec <= 0 {
        print("⏰ 時間です！")
        return 0
    }
    for count in sec..1 {
        print("⏳ 残り " + count + " 秒...")
        wait(1)
    }
    print("⏰ 時間です！")
    return 1
}

func timer_wait_ms(ms) {
    if ms > 0 { wait(ms / 1000) }
}
