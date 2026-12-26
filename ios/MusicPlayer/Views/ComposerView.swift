import SwiftUI

struct ComposerView: View {
    let composer: Composer
    @EnvironmentObject var store: AppStore
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    private var works: [Track] { catalog.byComposer(composer.id) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 14) {
                    CoverArt(seed: composer.name, url: nil, card: "c6", size: 64, radius: 18)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(composer.name)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(T.ink)
                        Text("\(composer.country) · \(composer.period)")
                            .font(.system(size: 12))
                            .foregroundColor(T.ink2)
                        Text(composer.years)
                            .font(.system(size: 11.5))
                            .foregroundColor(T.ink3)
                    }
                    Spacer()
                }

                Text(composer.bio)
                    .font(.system(size: 13.5))
                    .foregroundColor(T.ink)
                    .lineLimit(nil)

                Button {
                    store.toggleComposer(composer.id)
                } label: {
                    Label(store.isFavComposer(composer.id) ? "已收藏" : "收藏作曲家",
                          systemImage: store.isFavComposer(composer.id) ? "heart.fill" : "heart")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(T.red)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                SectionHeader(title: "代表作品")
                if works.isEmpty {
                    EmptyHint(text: "该作曲家暂无收录曲目")
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(works.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < works.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }
                }
            }
            .padding(16)
        }
        .background(T.bg.ignoresSafeArea())
        .navigationTitle(composer.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ComposerRow: View {
    let composer: Composer

    var body: some View {
        HStack(spacing: 12) {
            CoverArt(seed: composer.name, url: nil, card: "c6", size: 48, radius: 11)
            VStack(alignment: .leading, spacing: 2) {
                Text(composer.name)
                    .font(.system(size: 14.5, weight: .medium))
                    .foregroundColor(T.ink)
                Text("\(composer.country) · \(composer.period)")
                    .font(.system(size: 11.5))
                    .foregroundColor(T.ink2)
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 9)
    }
}
