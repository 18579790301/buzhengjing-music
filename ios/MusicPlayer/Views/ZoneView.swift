import SwiftUI

struct ZoneView: View {
    let zone: Zone
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    private var list: [Track] { catalog.byZone(zone.rawValue) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text(zone.name)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(T.ink)
                    Text(zone.subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(T.ink2)

                    Button {
                        player.playAll(list, origin: zone.name)
                    } label: {
                        Label("播放全部 \(list.count) 首", systemImage: "play.fill")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(T.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }

                    VStack(spacing: 0) {
                        ForEach(Array(list.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < list.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }
                }
                .padding(16)
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle(zone.name)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
