import SwiftUI

struct DiscoverView: View {
    private let catalog = Catalog.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    SectionHeader(title: "歌单推荐")
                        .padding(.horizontal, 16)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(catalog.playlists) { p in
                            NavigationLink(destination: PlaylistDetailView(playlist: p)) {
                                VStack(alignment: .leading, spacing: 10) {
                                    CoverArt(seed: p.name, url: nil, card: p.cover, size: 110, radius: 14)
                                        .frame(height: 110)
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(p.name)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(T.ink)
                                            .lineLimit(1)
                                        Text(p.desc)
                                            .font(.system(size: 11))
                                            .foregroundColor(T.ink2)
                                            .lineLimit(1)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    ForEach(Zone.allCases) { zone in
                        SectionHeader(title: zone.name)
                            .padding(.horizontal, 16)
                        VStack(spacing: 0) {
                            let list = catalog.byZone(zone.rawValue)
                            ForEach(Array(list.prefix(4).enumerated()), id: \.element.uid) { idx, t in
                                NavigationLink(destination: TrackDetailView(track: t)) {
                                    TrackRow(track: t, index: idx)
                                }
                                .buttonStyle(.plain)
                                if idx < min(4, list.count) - 1 { HLine().padding(.leading, 75) }
                            }
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("发现")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
