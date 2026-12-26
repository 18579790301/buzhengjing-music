import SwiftUI

struct InstrumentView: View {
    let instrument: Instrument
    @EnvironmentObject var store: AppStore
    private let catalog = Catalog.shared

    private var works: [Track] { catalog.byInstrument(instrument.id) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 14) {
                    CoverArt(seed: instrument.name, url: nil, card: "c3", size: 64, radius: 18)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(instrument.name)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(T.ink)
                        Text(instrument.family)
                            .font(.system(size: 12))
                            .foregroundColor(T.ink2)
                    }
                    Spacer()
                }

                Text(instrument.timbre)
                    .font(.system(size: 13.5))
                    .foregroundColor(T.ink)
                    .lineLimit(nil)

                Button {
                    store.toggleInstrument(instrument.id)
                } label: {
                    Label(store.isFavInstrument(instrument.id) ? "已收藏" : "收藏乐器",
                          systemImage: store.isFavInstrument(instrument.id) ? "heart.fill" : "heart")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(T.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                SectionHeader(title: "相关曲目")
                if works.isEmpty {
                    EmptyHint(text: "该乐器暂无收录曲目")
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
        .navigationTitle(instrument.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InstrumentRow: View {
    let instrument: Instrument

    var body: some View {
        HStack(spacing: 12) {
            CoverArt(seed: instrument.name, url: nil, card: "c3", size: 48, radius: 11)
            VStack(alignment: .leading, spacing: 2) {
                Text(instrument.name)
                    .font(.system(size: 14.5, weight: .medium))
                    .foregroundColor(T.ink)
                Text(instrument.family)
                    .font(.system(size: 11.5))
                    .foregroundColor(T.ink2)
            }
            Spacer()
            Text("\(instrument.workIDs.count) 首")
                .font(.system(size: 11))
                .foregroundColor(T.ink3)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 9)
    }
}
