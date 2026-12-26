import SwiftUI

struct SearchView: View {
    @State private var query = ""
    private let catalog = Catalog.shared

    private var q: String { query.trimmingCharacters(in: .whitespaces).lowercased() }

    private var tracks: [Track] {
        guard !q.isEmpty else { return [] }
        return catalog.tracks.filter { t in
            t.title.lowercased().contains(q)
                || (t.composer ?? "").lowercased().contains(q)
                || t.instrumentText.lowercased().contains(q)
                || (t.genre ?? "").lowercased().contains(q)
        }
    }

    private var composers: [Composer] {
        guard !q.isEmpty else { return [] }
        return catalog.composers.filter { $0.name.lowercased().contains(q) }
    }

    private var instruments: [Instrument] {
        guard !q.isEmpty else { return [] }
        return catalog.instruments.filter { $0.name.lowercased().contains(q) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if q.isEmpty {
                    EmptyHint(text: "输入曲名、作曲家或乐器名开始搜索")
                } else if tracks.isEmpty && composers.isEmpty && instruments.isEmpty {
                    EmptyHint(text: "清单里暂时没有匹配内容，换个关键词试试")
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(tracks.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < tracks.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }

                    if !composers.isEmpty {
                        SectionHeader(title: "作曲家")
                            .padding(.horizontal, 16)
                        VStack(spacing: 0) {
                            ForEach(composers) { c in
                                NavigationLink(destination: ComposerView(composer: c)) {
                                    ComposerRow(composer: c)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if !instruments.isEmpty {
                        SectionHeader(title: "乐器")
                            .padding(.horizontal, 16)
                        VStack(spacing: 0) {
                            ForEach(instruments) { i in
                                NavigationLink(destination: InstrumentView(instrument: i)) {
                                    InstrumentRow(instrument: i)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("搜索")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always))
        }
    }
}
