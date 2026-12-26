import SwiftUI

/// 通用曲目行：封面 + 标题 + 作曲家/乐器 + 时长 + 收藏
struct TrackRow: View {
    let track: Track
    var index: Int? = nil
    @EnvironmentObject var player: PlayerEngine
    @EnvironmentObject var store: AppStore

    var subtitle: String {
        var parts: [String] = []
        if let c = track.composer, !c.isEmpty { parts.append(c) }
        if !track.instrumentText.isEmpty { parts.append(track.instrumentText) }
        return parts.joined(separator: " · ")
    }

    var body: some View {
        HStack(spacing: 11) {
            if let i = index {
                Text("\(i + 1)")
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(T.ink3)
                    .frame(width: 24, alignment: .trailing)
            }

            CoverArt(seed: track.seed, url: track.cover, card: track.cover, size: 48, radius: 11)

            VStack(alignment: .leading, spacing: 2) {
                Text(track.title)
                    .font(.system(size: 14.5, weight: .medium))
                    .foregroundColor(T.ink)
                    .lineLimit(1)
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.system(size: 11.5))
                        .foregroundColor(T.ink2)
                        .lineLimit(1)
                }
            }

            Spacer()

            if track.duration > 0 {
                Text(fmtTime(track.duration))
                    .font(.system(size: 11.5))
                    .foregroundColor(T.ink3)
            }

            Button {
                store.toggleFavorite(track)
            } label: {
                Image(systemName: store.isFavorite(track) ? "heart.fill" : "heart")
                    .font(.system(size: 16))
                    .foregroundColor(store.isFavorite(track) ? T.red : T.ink3)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 9)
    }
}
