import Foundation

/// 搜索结果的版本过滤：只剔翻唱 / 现场 / 伴奏 / remix 等杂版，把原版排到最前。
/// 注意：本应用曲目本身多为器乐 / 纯音乐，不能把乐器名、纯音乐当作噪声剔除。
enum SearchFilter {
    static let noiseWords: [String] = [
        "翻唱", "cover", "live", "现场", "演唱会", "春晚", "联欢", "晚会",
        "伴奏", "off vocal", "remix", "dj", "降调", "升调", "加速版", "减速版",
        "铃声", "彩铃", "片段", "剪辑", "串烧", "鬼畜", "8d", "环绕",
        "reaction", "解说", "教程", "教学", "扒带", "合集", "纯享",
        "女声版", "男声版", "童声", "抖音版", "改编自"
    ]

    static func bareTitle(_ s: String) -> String {
        var out = s
        for mark in ["（", "(", "【", "["] {
            if let r = out.range(of: mark) { out = String(out[..<r.lowerBound]) }
        }
        return out.trimmingCharacters(in: .whitespaces)
    }

    static func isNoise(_ t: Track) -> Bool {
        if t.title.trimmingCharacters(in: .whitespaces).isEmpty { return true }
        let hay = (t.title + " " + t.artist).lowercased()
        for w in noiseWords where hay.contains(w) { return true }
        return false
    }

    private static func norm(_ s: String) -> String {
        s.lowercased()
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "　", with: "")
    }

    static func rank(_ list: [Track], query: String) -> [Track] {
        let q = norm(query)
        let qBare = norm(bareTitle(query))
        let tokens = q.split(whereSeparator: { $0 == " " || $0 == "-" || $0 == "·" }).map(String.init)
        let words = tokens.isEmpty ? [q] : tokens

        func score(_ t: Track) -> Double {
            let title = norm(t.title)
            let bare = norm(bareTitle(t.title))
            let artist = norm(t.artist)
            var s: Double = 0

            if bare == q || bare == qBare { s += 120 }
            if title == q { s += 20 }
            if bare.hasPrefix(q) || qBare.hasPrefix(bare) { s += 35 }
            if !bare.isEmpty, q.contains(bare) { s += 25 }
            if artist.contains(q) || (qBare.count >= 2 && artist.contains(qBare)) { s += 70 }
            for w in words where w.count >= 2 {
                if bare.contains(w) { s += 18 }
                if artist.contains(w) { s += 30 }
            }
            if t.title.contains("（") || t.title.contains("(") { s -= 14 }
            if t.title.contains("/") || t.title.contains("|") { s -= 10 }
            s -= Double(t.title.count) * 0.25
            if t.duration > 0 && t.duration < 75 { s -= 40 }
            if t.duration > 600 { s -= 25 }
            return s
        }

        var seen = Set<String>()
        return list
            .filter { !isNoise($0) }
            .map { ($0, score($0)) }
            .sorted { $0.1 > $1.1 }
            .compactMap { pair -> Track? in
                let key = norm(bareTitle(pair.0.title)) + "|" + norm(pair.0.artist)
                return seen.insert(key).inserted ? pair.0 : nil
            }
    }
}
