import SwiftUI

struct PlaylistDetailView: View {
    let playlist: Playlist
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    private var tracks: [Track] { catalog.related(playlist.workIDs) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                CoverArt(seed: playlist.name, url: nil, card: playlist.cover, size: 120, radius: 18)
                    .frame(maxWidth: .infinity)
                VStack(alignment: .leading, spacing: 6) {
                    Text(playlist.name)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(T.ink)
                    Text(playlist.desc)
                        .font(.system(size: 13))
                        .foregroundColor(T.ink2)
                }

                if !tracks.isEmpty {
                    Button {
                        player.playAll(tracks, origin: playlist.name)
                    } label: {
                        Label("播放全部 \(tracks.count) 首", systemImage: "play.fill")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(T.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }

                    VStack(spacing: 0) {
                        ForEach(Array(tracks.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < tracks.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }
                } else {
                    EmptyHint(text: "这个歌单还没有收录曲目")
                }
            }
            .padding(16)
        }
        .background(T.bg.ignoresSafeArea())
        .navigationTitle(playlist.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
