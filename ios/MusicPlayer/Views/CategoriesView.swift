import SwiftUI

struct CategoriesView: View {
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    @State private var country: String?
    @State private var period: String?
    @State private var genre: String?
    @State private var instrument: String?
    @State private var mood: String?
    @State private var scene: String?
    @State private var difficulty: String?
    @State private var zone: String?

    private var filtered: [Track] {
        catalog.tracks.filter { t in
            if let v = country, t.country != v { return false }
            if let v = period, t.period != v { return false }
            if let v = genre, t.genre != v { return false }
            if let v = instrument, !t.instrument.contains(v) { return false }
            if let v = mood, !t.mood.contains(v) { return false }
            if let v = scene, !t.scene.contains(v) { return false }
            if let v = difficulty, t.difficulty != v { return false }
            if let v = zone, t.zone != v { return false }
            return true
        }
    }

    private var countries: [String] { Set(catalog.tracks.compactMap(\.country)).sorted() }
    private var periods: [String] { Set(catalog.tracks.compactMap(\.period)).sorted() }
    private var genres: [String] { Set(catalog.tracks.compactMap(\.genre)).sorted() }
    private var instruments: [String] { Set(catalog.tracks.flatMap(\.instrument)).sorted() }
    private var moods: [String] { Set(catalog.tracks.flatMap(\.mood)).sorted() }
    private var scenes: [String] { Set(catalog.tracks.flatMap(\.scene)).sorted() }
    private var difficulties: [String] { ["入门级", "进阶级", "深度赏析级"] }
    private var zones: [String] { Zone.allCases.map(\.rawValue) }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    filterRow(title: "国家 / 地区", options: countries, selection: $country)
                    filterRow(title: "风格时期", options: periods, selection: $period)
                    filterRow(title: "体裁", options: genres, selection: $genre)
                    filterRow(title: "乐器", options: instruments, selection: $instrument)
                    filterRow(title: "情绪", options: moods, selection: $mood)
                    filterRow(title: "场景", options: scenes, selection: $scene)
                    filterRow(title: "难度", options: difficulties, selection: $difficulty)
                    filterRow(title: "内容板块", options: zones, selection: $zone, label: { Zone(rawValue: $0)?.name ?? $0 })

                    HStack {
                        Text("共 \(filtered.count) 首")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(T.ink)
                        Spacer()
                        if !filtered.isEmpty {
                            Button {
                                player.playAll(filtered, origin: "分类")
                            } label: {
                                Label("播放全部", systemImage: "play.fill")
                                    .font(.system(size: 13, weight: .medium))
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    VStack(spacing: 0) {
                        ForEach(Array(filtered.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < filtered.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }
                    .padding(.bottom, 30)
                }
                .padding(.top, 10)
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("分类")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func filterRow(title: String, options: [String], selection: Binding<String?>,
                           label: ((String) -> String)? = nil) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(T.ink2)
                .padding(.horizontal, 16)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(options, id: \.self) { v in
                        let on = selection.wrappedValue == v
                        Button {
                            selection.wrappedValue = on ? nil : v
                        } label: {
                            ChipView(text: label?(v) ?? v, on: on)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }
}
