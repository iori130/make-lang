# pen.mk - MAKE 1.3.0 Official Pen Graphics Package

let _DEF_X = 300
let _DEF_Y = 225
let _DEF_ANGLE = -90
let _DEF_COLOR = "#2b5b84"
let _DEF_WIDTH = 3

let _pen_x = _DEF_X
let _pen_y = _DEF_Y
let _pen_angle = _DEF_ANGLE
let _pen_is_down = 1
let _pen_color = _DEF_COLOR
let _pen_width = _DEF_WIDTH

func pen_down() { let _pen_is_down = 1 }
func pen_up() { let _pen_is_down = 0 }
func pen_color(c) { let _pen_color = c }

func pen_width(w) {
    if w > 0 { let _pen_width = w }
}

func pen_turn(deg) { let _pen_angle = (_pen_angle + deg) % 360 }
func pen_right(deg) { pen_turn(deg) }
func pen_left(deg) { pen_turn(-deg) }
func pen_heading(deg) { let _pen_angle = deg % 360 }

func pen_move(dist) {
    let nx = _pen_x + dist * cos(_pen_angle)
    let ny = _pen_y + dist * sin(_pen_angle)
    if _pen_is_down == 1 {
        __draw_line(_pen_x, _pen_y, nx, ny, _pen_color, _pen_width)
    }
    let _pen_x = nx
    let _pen_y = ny
}

func pen_back(dist) { pen_move(-dist) }

func pen_goto(x, y) {
    if _pen_is_down == 1 {
        __draw_line(_pen_x, _pen_y, x, y, _pen_color, _pen_width)
    }
    let _pen_x = x
    let _pen_y = y
}

func pen_circle(r) {
    if _pen_is_down == 1 {
        __draw_circle(_pen_x, _pen_y, r, _pen_color, _pen_width)
    }
}

func pen_dot(size) {
    __draw_circle(_pen_x, _pen_y, size / 2, _pen_color, size)
}

func pen_x() { return _pen_x }
func pen_y() { return _pen_y }
func pen_angle() { return _pen_angle }

func pen_clear() { __draw_clear() }

func pen_reset() {
    let _pen_x = _DEF_X
    let _pen_y = _DEF_Y
    let _pen_angle = _DEF_ANGLE
    let _pen_is_down = 1
    let _pen_color = _DEF_COLOR
    let _pen_width = _DEF_WIDTH
    __draw_clear()
}
