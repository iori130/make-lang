# math.mk - MAKE 1.3.0 Official Math Package

let PI  = 3.141592653589793
let E   = 2.718281828459045
let PHI = 1.618033988749895
let _math_res = 0

func math_abs(x) {
    if x < 0 { let _math_res = 0 - x } else { let _math_res = x }
    return _math_res
}

func math_max(a, b) {
    if a > b { let _math_res = a } else { let _math_res = b }
    return _math_res
}

func math_min(a, b) {
    if a < b { let _math_res = a } else { let _math_res = b }
    return _math_res
}

func math_clamp(x, min_val, max_val) {
    if x < min_val { return min_val }
    if x > max_val { return max_val }
    return x
}

func math_lerp(a, b, t) {
    return a + (b - a) * t
}

func math_pow(base, exp) {
    if exp == 0 { return 1 }
    if base == 0 { return 0 }
    let res = 1
    let count = exp
    if exp < 0 { let count = 0 - exp }
    for i in 1..count {
        let res = res * base
    }
    if exp < 0 { let _math_res = 1 / res } else { let _math_res = res }
    return _math_res
}

func math_sqrt(x) {
    if x <= 0 {
        let _math_res = 0
        return 0
    }
    let guess = x / 2
    if guess == 0 { let guess = 1 }
    for i in 1..25 {
        let guess = (guess + x / guess) / 2
    }
    let _math_res = guess
    return _math_res
}

func math_factorial(n) {
    if n <= 1 { return 1 }
    let res = 1
    for i in 2..n {
        let res = res * i
    }
    let _math_res = res
    return _math_res
}

func math_gcd(a, b) {
    let x = math_abs(a)
    let y = math_abs(b)
    while y != 0 {
        let temp = y
        let y = x % y
        let x = temp
    }
    return x
}

func math_deg2rad(deg) { return deg * PI / 180 }
func math_rad2deg(rad) { return rad * 180 / PI }

func math_sum(items) {
    let total = 0
    for v in items {
        let total = total + v
    }
    let _math_res = total
    return _math_res
}

func math_avg(items) {
    let n = len(items)
    if n == 0 { return 0 }
    let _math_res = math_sum(items) / n
    return _math_res
}

func math_list_max(items) {
    if len(items) == 0 { return 0 }
    let m = items[0]
    for v in items {
        if v > m { let m = v }
    }
    return m
}

func math_list_min(items) {
    if len(items) == 0 { return 0 }
    let m = items[0]
    for v in items {
        if v < m { let m = v }
    }
    return m
}
