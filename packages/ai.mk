# ai.mk - MAKE 1.3.0 Official Mini-AI & Machine Learning Package

# 1. ルールベース対話 AI
func ai_chat(msg) {
    if msg == "こんにちは" { return "こんにちは！何かお手伝いできますか？" }
    if msg == "おはよう" { return "おはようございます！今日も良いコード日和ですね。" }
    if msg == "こんばんは" { return "こんばんは！夜遅くまで開発お疲れさまです。" }
    if msg == "ありがとう" { return "どういたしまして！いつでも呼んでくださいね。" }
    if msg == "MAKE" { return "MAKE 1.3.0 はアイデアをすぐ形にできる素晴らしい言語です！" }

    let r = random(1, 3)
    if r == 1 { return "なるほど、「" + msg + "」ですね！興味深いです。" }
    if r == 2 { return "それについて、もう少し詳しく教えてください！" }
    return "「" + msg + "」について一緒に考えてみましょう！"
}

# 2. 感情分析 AI（ポジティブ: 1 / ネガティブ: -1 / 中立: 0）
func ai_sentiment(word) {
    let pos = ["嬉しい", "楽しい", "最高", "好き", "成功", "すごい", "やった", "happy", "good", "great"]
    let neg = ["悲しい", "辛い", "失敗", "嫌い", "無理", "最悪", "疲れ", "sad", "bad", "error"]

    for p in pos {
        if word == p { return 1 }
    }
    for n in neg {
        if word == n { return -1 }
    }
    return 0
}

# 3. 機械学習：1次元線形回帰予測 ai_predict(xs, ys, target_x)
func ai_predict(xs, ys, target_x) {
    let n = len(xs)
    if n == 0 { return 0 }
    if n == 1 { return ys[0] }

    let sum_x = 0
    let sum_y = 0
    for i in 0..(n - 1) {
        let sum_x = sum_x + xs[i]
        let sum_y = sum_y + ys[i]
    }
    let avg_x = sum_x / n
    let avg_y = sum_y / n

    let num = 0
    let den = 0
    for i in 0..(n - 1) {
        let dx = xs[i] - avg_x
        let dy = ys[i] - avg_y
        let num = num + dx * dy
        let den = den + dx * dx
    }

    if den == 0 { return avg_y }
    let slope = num / den
    let intercept = avg_y - slope * avg_x
    return slope * target_x + intercept
}

# 4. ニューラルネットワーク活性化関数（ReLU / シグモイド近似）
func ai_relu(x) {
    if x > 0 { return x }
    return 0
}

func ai_sigmoid(x) {
    if x <= -5 { return 0 }
    if x >= 5 { return 1 }
    return 0.5 + x * 0.1
}
