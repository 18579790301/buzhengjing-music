import SwiftUI

// MARK: - 设计令牌（对齐早期原型配色）

enum T {
    static let bg      = Color(hex: 0xF2F2F7)
    static let bgGroup = Color(hex: 0xE9E9EE)
    static let card    = Color.white
    static let ink     = Color(hex: 0x1C1C1E)
    static let ink2    = Color(hex: 0x8E8E93)
    static let ink3    = Color(hex: 0xB8B8BE)
    static let line    = Color(hex: 0xE5E5EA)
    static let blue    = Color(hex: 0x0A84FF)
    static let red     = Color(hex: 0xE0524A)
    static let purple  = Color(hex: 0x7D5FFF)
}

extension Color {
    init(hex: UInt32) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue:  Double(hex & 0xFF) / 255.0,
            opacity: 1.0
        )
    }
}

// MARK: - 卡片

struct CardBG: ViewModifier {
    var padding: CGFloat = 14
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, padding)
            .background(T.card)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: Color.black.opacity(0.05), radius: 3, x: 0, y: 1)
    }
}

extension View {
    func cardBG(padding: CGFloat = 14) -> some View {
        modifier(CardBG(padding: padding))
    }
}

// MARK: - 区块标题

struct SectionHeader: View {
    let title: String
    var action: String? = nil
    var onTap: () -> Void = {}

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(T.ink)
            Spacer()
            if let action = action {
                Button(action: { onTap() }) {
                    Text(action)
                        .font(.system(size: 12.5))
                        .foregroundColor(T.ink2)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 14)
        .padding(.bottom, 8)
    }
}

// MARK: - 胶囊标签

struct ChipView: View {
    let text: String
    var on: Bool = false
    var body: some View {
        Text(text)
            .font(.system(size: 12.5, weight: on ? .semibold : .regular))
            .foregroundColor(on ? .white : T.ink2)
            .padding(.horizontal, 13)
            .frame(height: 30)
            .background(on ? T.blue : T.bgGroup)
            .clipShape(Capsule())
    }
}

// MARK: - 封面（内置色卡渐变 / 在线封面）

struct CoverArt: View {
    let seed: String
    var url: String? = nil
    var card: String? = nil
    var size: CGFloat = 50
    var radius: CGFloat = 11
    var showNote: Bool = true

    private static let cards: [String: [UInt32]] = [
        "c1": [0x6E7FF3, 0x9B6BF3],
        "c2": [0xF08A7C, 0xE8A35C],
        "c3": [0x5FB3A1, 0x5B8DEF],
        "c4": [0x7D5FFF, 0x5B8DEF],
        "c5": [0xE0524A, 0xF08A7C],
        "c6": [0x3E4A6B, 0x6E7FF3]
    ]

    private static let fallbacks: [[UInt32]] = [
        [0x6E7FF3, 0x9B6BF3], [0xF08A7C, 0xE8A35C],
        [0x5FB3A1, 0x5B8DEF], [0x7D5FFF, 0x5B8DEF],
        [0xE0524A, 0xF08A7C], [0x3E4A6B, 0x6E7FF3]
    ]

    private var colors: [Color] {
        let hex: [UInt32]
        if let c = card, let p = Self.cards[c] {
            hex = p
        } else {
            var h = UInt32(2166136261)
            for u in seed.unicodeScalars { h = (h ^ UInt32(u.value)) &* 16777619 }
            hex = Self.fallbacks[Int(h % UInt32(Self.fallbacks.count))]
        }
        return [Color(hex: hex[0]), Color(hex: hex[1])]
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            if let s = url, let u = URL(string: s) {
                AsyncImage(url: u) { phase in
                    if let img = phase.image {
                        img.resizable().scaledToFill()
                    } else if showNote {
                        noteMark
                    }
                }
            } else if showNote {
                noteMark
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }

    private var noteMark: some View {
        Image(systemName: "music.note")
            .font(.system(size: size * 0.34, weight: .medium))
            .foregroundColor(.white.opacity(0.55))
    }
}

// MARK: - 细线

struct HLine: View {
    var body: some View {
        Rectangle()
            .fill(T.line)
            .frame(height: 0.5)
    }
}

// MARK: - 空状态

struct EmptyHint: View {
    let text: String
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "music.note.list")
                .font(.system(size: 30, weight: .light))
                .foregroundColor(T.ink3)
            Text(text)
                .font(.system(size: 13))
                .foregroundColor(T.ink2)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

// MARK: - 格式化

func fmtTime(_ seconds: Double) -> String {
    guard seconds.isFinite, seconds > 0 else { return "0:00" }
    let s = Int(seconds)
    return String(format: "%d:%02d", s / 60, s % 60)
}

func fmtBytes(_ bytes: Int64) -> String {
    let mb = Double(bytes) / 1024.0 / 1024.0
    if mb >= 1024 { return String(format: "%.1f GB", mb / 1024.0) }
    if mb >= 0.1 { return String(format: "%.0f MB", mb) }
    return String(format: "%.0f KB", Double(bytes) / 1024.0)
}
