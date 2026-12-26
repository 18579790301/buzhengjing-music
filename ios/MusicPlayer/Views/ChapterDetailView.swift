import SwiftUI

struct ChapterDetailView: View {
    let chapter: LearningChapter
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    private var tracks: [Track] { catalog.related(chapter.workIDs) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                CoverArt(seed: chapter.title, url: nil, card: "c4", size: 110, radius: 18)
                    .frame(maxWidth: .infinity)

                VStack(alignment: .leading, spacing: 6) {
                    Text(chapter.title)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(T.ink)
                    Text(chapter.desc)
                        .font(.system(size: 13))
                        .foregroundColor(T.ink2)
                }

                if let guide = chapter.guide, !guide.isEmpty {
                    Text(guide)
                        .font(.system(size: 13.5))
                        .foregroundColor(T.ink)
                        .lineLimit(nil)
                }

                if !chapter.points.isEmpty {
                    SectionHeader(title: "本章要点")
                    VStack(alignment: .leading, spacing: 9) {
                        ForEach(chapter.points, id: \.self) { p in
                            HStack(alignment: .top, spacing: 10) {
                                Circle()
                                    .fill(T.blue)
                                    .frame(width: 6, height: 6)
                                    .padding(.top, 7)
                                Text(p)
                                    .font(.system(size: 13.5))
                                    .foregroundColor(T.ink)
                                    .lineLimit(nil)
                            }
                        }
                    }
                }

                SectionHeader(title: "代表曲目")
                if !tracks.isEmpty {
                    Button {
                        player.playAll(tracks, origin: chapter.title)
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
                    EmptyHint(text: "本章收录曲目整理中")
                }
            }
            .padding(16)
        }
        .background(T.bg.ignoresSafeArea())
        .navigationTitle(chapter.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
