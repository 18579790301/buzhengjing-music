import SwiftUI

struct SearchView: View {
    @EnvironmentObject var player: PlayerEngine
    @EnvironmentObject var store: AppStore
    private let catalog = Catalog.shared

    @State private var query = ""
    @State private var online: [Track] = []
    @State private var loading = false
    @State private var searchToken = 0

    private var trimmed: String { query.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var q: String { trimmed.lowercased() }

    private var localTracks: [Track] {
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
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(localTracks.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < localTracks.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }

                    if !composers.isEmpty {
                        SectionHeader(title: "作曲家").padding(.horizontal, 16)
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
                        SectionHeader(title: "乐器").padding(.horizontal, 16)
                        VStack(spacing: 0) {
                            ForEach(instruments) { i in
                                NavigationLink(destination: InstrumentView(instrument: i)) {
                                    InstrumentRow(instrument: i)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if loading {
                        HStack(spacing: 10) {
                            ProgressView()
                            Text("正在搜索在线音源…")
                                .font(.system(size: 13))
                                .foregroundColor(T.ink2)
                        }
                        .padding(.top, 18)
                    }

                    if !online.isEmpty {
                        SectionHeader(title: "在线音源").padding(.horizontal, 16)
                        VStack(spacing: 0) {
                            ForEach(Array(online.enumerated()), id: \.element.uid) { idx, t in
                                NavigationLink(destination: TrackDetailView(track: t)) {
                                    TrackRow(track: t, index: localTracks.count + idx)
                                }
                                .buttonStyle(.plain)
                                if idx < online.count - 1 { HLine().padding(.leading, 75) }
                            }
                        }
                    }

                    if localTracks.isEmpty && online.isEmpty && composers.isEmpty
                        && instruments.isEmpty && !loading {
                        EmptyHint(text: "没有匹配内容，换个曲名或作曲家试试")
                    }
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("搜索")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always))
            .onChange(of: query) { newValue in scheduleSearch(newValue) }
        }
    }

    // MARK: - 在线搜索（防抖 1 秒）

    private func scheduleSearch(_ raw: String) {
        let t = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        searchToken += 1
        let token = searchToken
        if t.isEmpty {
            online = []
            loading = false
            return
        }
        loading = true
        Task {
            try? await Task.sleep(nanoseconds: 1_000_000_000)
            guard token == searchToken else { return }
            await runOnline(t, token: token)
        }
    }

    private func runOnline(_ keyword: String, token: Int) async {
        async let kw = try? KuwoAPI.search(keyword, limit: 20)
        async let ne = try? NetEaseAPI.search(keyword, limit: 20)
        async let kg = try? KugouAPI.search(keyword, limit: 20)

        var lists: [[Track]] = []
        if let a = await kw { lists.append(a) }
        if let b = await ne { lists.append(b) }
        if let c = await kg { lists.append(c) }

        let merged = Self.merge(lists, exclude: localTracks)
        await MainActor.run {
            guard token == searchToken else { return }
            online = merged
            loading = false
        }
    }

    private static func key(_ t: Track) -> String {
        (t.title + t.artist).lowercased()
            .replacingOccurrences(of: " ", with: "")
    }

    private static func merge(_ lists: [[Track]], exclude: [Track]) -> [Track] {
        var seen = Set<String>()
        for t in exclude { seen.insert(key(t)) }
        var out: [Track] = []
        for list in lists {
            for t in list {
                let k = key(t)
                if seen.contains(k) { continue }
                seen.insert(k)
                out.append(t)
            }
        }
        return out
    }
}
