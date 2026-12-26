import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var store: AppStore
    @EnvironmentObject var player: PlayerEngine
    private let catalog = Catalog.shared

    @State private var favTab = 0
    @State private var showAbout = false

    private var favTracks: [Track] {
        catalog.tracks.filter { store.favorites.contains($0.uid) }
    }
    private var favComposers: [Composer] {
        catalog.composers.filter { store.isFavComposer($0.id) }
    }
    private var favInstruments: [Instrument] {
        catalog.instruments.filter { store.isFavInstrument($0.id) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // 署名卡片
                    HStack(spacing: 14) {
                        CoverArt(seed: "不正经音乐", url: nil, card: "c1", size: 64, radius: 18)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("月亮维修工")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(T.ink)
                            Text("一个喜欢音乐的人")
                                .font(.system(size: 12.5))
                                .foregroundColor(T.ink2)
                        }
                        Spacer()
                    }
                    .padding(16)
                    .background(T.card)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    // 缓存与清理
                    VStack(spacing: 12) {
                        HStack {
                            Text("本地缓存")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(T.ink)
                            Spacer()
                            Text(fmtBytes(store.cacheBytes))
                                .font(.system(size: 13))
                                .foregroundColor(T.ink2)
                        }
                        Button {
                            Task { await store.clearCache() }
                        } label: {
                            Label("一键清除缓存", systemImage: "trash")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(T.red)
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(T.bgGroup)
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        Text("缓存只清理听过的音频，歌单、收藏不会被删除。")
                            .font(.system(size: 11))
                            .foregroundColor(T.ink3)
                    }
                    .padding(16)
                    .background(T.card)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal, 16)

                    // 收藏分段
                    VStack(spacing: 0) {
                        HStack(spacing: 0) {
                            favTabButton("单曲", 0)
                            favTabButton("作曲家", 1)
                            favTabButton("乐器", 2)
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 8)

                        switch favTab {
                        case 0: favTrackList
                        case 1: favComposerList
                        default: favInstrumentList
                        }
                    }

                    // 版权说明
                    Button {
                        showAbout = true
                    } label: {
                        HStack {
                            Label("版权与授权说明", systemImage: "doc.text")
                                .font(.system(size: 14.5))
                                .foregroundColor(T.ink)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(T.ink3)
                        }
                        .padding(16)
                        .background(T.card)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 30)
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showAbout) {
                AboutView()
            }
        }
    }

    private func favTabButton(_ label: String, _ idx: Int) -> some View {
        Button { favTab = idx } label: {
            Text(label)
                .font(.system(size: 13, weight: favTab == idx ? .semibold : .regular))
                .foregroundColor(favTab == idx ? T.blue : T.ink2)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
        }
    }

    @ViewBuilder private var favTrackList: some View {
        if favTracks.isEmpty {
            EmptyHint(text: "还没有收藏的曲目")
        } else {
            VStack(spacing: 0) {
                ForEach(Array(favTracks.enumerated()), id: \.element.uid) { idx, t in
                    NavigationLink(destination: TrackDetailView(track: t)) {
                        TrackRow(track: t, index: idx)
                    }
                    .buttonStyle(.plain)
                    if idx < favTracks.count - 1 { HLine().padding(.leading, 75) }
                }
            }
        }
    }

    @ViewBuilder private var favComposerList: some View {
        if favComposers.isEmpty {
            EmptyHint(text: "还没有收藏的作曲家")
        } else {
            VStack(spacing: 0) {
                ForEach(favComposers) { c in
                    NavigationLink(destination: ComposerView(composer: c)) {
                        ComposerRow(composer: c)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    @ViewBuilder private var favInstrumentList: some View {
        if favInstruments.isEmpty {
            EmptyHint(text: "还没有收藏的乐器")
        } else {
            VStack(spacing: 0) {
                ForEach(favInstruments) { inst in
                    NavigationLink(destination: InstrumentView(instrument: inst)) {
                        InstrumentRow(instrument: inst)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
