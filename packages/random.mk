# random.mk - MAKE 1.3.0 Official Random Package

# 1. 指定範囲の整数乱数 rand_int(min, max)
func rand_int(min, max) {
    return random(min, max)
}

# 2. 0.0 〜 1.0 の小数乱数 rand_float()
func rand_float() {
    return random(0, 10000) / 10000
}

# 3. 確率判定 rand_chance(percent)
func rand_chance(percent) {
    if percent <= 0 {
        return 0
    }
    if percent >= 100 {
        return 1
    }
    if random(1, 100) <= percent {
        return 1
    }
    return 0
}

# 4. リストからランダムに1つ選ぶ rand_choice(items)
func rand_choice(items) {
    let n = len(items)
    if n == 0 {
        return ""
    }
    return items[random(0, n - 1)]
}

# 5. サイコロを振る rand_dice(sides)
func rand_dice(sides) {
    if sides <= 1 {
        return 1
    }
    return random(1, sides)
}

# 6. リストの要素をシャッフルした新しいリストを返す rand_shuffle(items)
func rand_shuffle(items) {
    let res = []
    for x in items {
        push(res, x)
    }
    let i = len(res) - 1
    while i > 0 {
        let j = random(0, i)
        let tmp = res[i]
        let res[i] = res[j]
        let res[j] = tmp
        let i = i - 1
    }
    return res
}
