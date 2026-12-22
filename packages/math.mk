# math.mk - MAKE 1.2.0 Official Math Package
# 定数（円周率・自然対数の底）
let PI = 3.141592653589793
let E  = 2.718281828459045

# 計算結果を保持する変数（変数に代入して使いたいときに参照）
let _math_res = 0

# 1. 絶対値 |x|
func math_abs(x) {
    if x < 0 {
        let _math_res = 0 - x
    } else {
        let _math_res = x
    }
}

# 2. 最大値 max(a, b)
func math_max(a, b) {
    if a > b {
        let _math_res = a
    } else {
        let _math_res = b
    }
}

# 3. 最小値 min(a, b)
func math_min(a, b) {
    if a < b {
        let _math_res = a
    } else {
        let _math_res = b
    }
}

# 4. べき乗 pow(base, exp) ※整数乗に対応
func math_pow(base, exp) {
    if exp == 0 {
        let _math_res = 1
    } else {
        let res = 1
        let count = exp
        if exp < 0 {
            let count = 0 - exp
        }
        for i in 1..count {
            let res = res * base
        }
        if exp < 0 {
            let _math_res = 1 / res
        } else {
            let _math_res = res
        }
    }
}

# 5. 平方根 sqrt(x) ※ニュートン法で高精度に計算
func math_sqrt(x) {
    if x <= 0 {
        let _math_res = 0
    } else {
        let guess = x / 2
        if guess == 0 {
            let guess = 1
        }
        for i in 1..20 {
            let guess = (guess + x / guess) / 2
        }
        let _math_res = guess
    }
}

# 6. 階乗 factorial(n) ※例: 5! = 120
func math_factorial(n) {
    if n <= 1 {
        let _math_res = 1
    } else {
        let res = 1
        for i in 2..n {
            let res = res * i
        }
        let _math_res = res
    }
}

# 7. リストの合計 math_sum(list)
func math_sum(items) {
    let total = 0
    for v in items {
        let total = total + v
    }
    let _math_res = total
}

# 8. リストの平均 math_avg(list)
func math_avg(items) {
    let n = len(items)
    if n == 0 {
        let _math_res = 0
    } else {
        math_sum(items)
        let _math_res = _math_res / n
    }
}
