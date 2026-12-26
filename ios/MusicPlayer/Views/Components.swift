import SwiftUI

extension Color {
    static let ink = Color(red: 28/255, green: 28/255, blue: 30/255)
    static let sub = Color(red: 142/255, green: 142/255, blue: 147/255)
    static let line = Color(red: 229/255, green: 229/255, blue: 234/255)
    static let brand = Color(red: 10/255, green: 132/255, blue: 255/255)
    static let appBg = Color(red: 242/255, green: 242/255, blue: 247/255)
    static let favorite = Color(red: 224/255, green: 82/255, blue: 74/255)
}

func coverGradient(_ cover: String?) -> LinearGradient {
    let pairs: [String: [Color]] = [
        "c1": [Color(red: 110/255, green: 127/255, blue: 243/255), Color(red: 155/255, green: 107/255, blue: 243/255)],
        "c2": [Color(red: 240/255, green: 138/255, blue: 124/255), Color(red: 232/255, green: 163/255, blue: 92/255)],
        "c3": [Color(red: 95/255, green: 179/255, blue: 161/255), Color(red: 91/255, green: 141/255, blue: 239/255)],
        "c4": [Color(red: 125/255, green: 95/255, blue: 255/255), Color(red: 91/255, green: 141/255, blue: 239/255)],
        "c5": [Color(red: 224/255, green: 82/255, blue: 74/255), Color(red: 240/255, green: 138/255, blue: 124/255)],
        "c6": [Color(red: 62/255, green: 74/255, blue: 107/255), Color(red: 110/255, green: 127/255, blue: 243/255)],
    ]
    let colors = pairs[cover ?? "c1"] ?? pairs["c1"]!
    return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
}

func formatDuration(_ sec: Int?) -> String {
    guard let sec else { return "—" }
    return "\(sec/60):\(String(format: "%02d", sec%60))"
}

struct TrackRow: View {
    let track: Track
    @EnvironmentObject var store: Store
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 14)
                .fill(coverGradient(track.cover))
                .frame(width: 54, height: 54)
                .overlay(Image(systemName: "music.note").foregroundColor(.white))
            VStack(alignment: .leading, spacing: 3) {
                Text(track.titleCn).font(.system(size: 15, weight: .semibold)).lineLimit(1)
                Text("\(store.composer(id: track.composerId)?.name ?? "—") · \(track.genre ?? "—") · \(formatDuration(track.durationSeconds))")
                    .font(.system(size: 12)).foregroundColor(.sub)
            }
            Spacer()
            Button {
                store.toggleFav(track.id)
            } label: {
                Image(systemName: "heart.fill")
                    .foregroundColor(store.favorites.contains(track.id) ? .favorite : .sub)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 10)
        .contentShape(Rectangle())
    }
}

struct SectionTitle: View {
    let title: String
    var more: String?
    var body: some View {
        HStack {
            Text(title).font(.system(size: 18, weight: .bold))
            Spacer()
            if let more { Text(more).font(.system(size: 12)).foregroundColor(.brand) }
        }
        .padding(.horizontal, 16)
        .padding(.top, 18)
    }
}
