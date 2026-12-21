# timer.mk - MAKE 1.1.0 Official Timer Package
let _timer_start_ms = __now_ms()

func timer_start() {
    let _timer_start_ms = __now_ms()
}

func timer_now() {
    let elapsed = (__now_ms() - _timer_start_ms) / 1000
    print("経過時間: " + elapsed + " 秒")
}

func timer_countdown(sec) {
    for count in sec..1 {
        print("残り " + count + " 秒...")
        wait(1)
    }
    print("⏰ 時間です！")
}
