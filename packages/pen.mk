# pen.mk - MAKE 1.1.0 Official Pen Graphics Package
let _pen_x = 300
let _pen_y = 225
let _pen_angle = -90
let _pen_is_down = 1
let _pen_color = "#2b5b84"
let _pen_width = 3

func pen_down() {
    let _pen_is_down = 1
}

func pen_up() {
    let _pen_is_down = 0
}

func pen_color(c) {
    let _pen_color = c
}

func pen_width(w) {
    let _pen_width = w
}

func pen_turn(deg) {
    let _pen_angle = _pen_angle + deg
}
func pen_move(dist) {
    let nx = _pen_x + dist * cos(_pen_angle)
    let ny = _pen_y + dist * sin(_pen_angle)
    if _pen_is_down == 1 {
        __draw_line(_pen_x, _pen_y, nx, ny, _pen_color, _pen_width)
    }
    let _pen_x = nx
    let _pen_y = ny
}

func pen_goto(x, y) {
    let _pen_x = x
    let _pen_y = y
}

func pen_circle(r) {
    if _pen_is_down == 1 {
        __draw_circle(_pen_x, _pen_y, r, _pen_color, _pen_width)
    }
}

func pen_clear() {
    __draw_clear()
}

func pen_reset() {
    let _pen_x = 300
    let _pen_y = 225
    let _pen_angle = -90
    let _pen_is_down = 1
    let _pen_color = "#2b5b84"
    let _pen_width = 3
    __draw_clear()
}
