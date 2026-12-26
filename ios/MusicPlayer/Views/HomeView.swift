import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: AppStore
    private let catalog = Catalog.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 8) {
                    // 搜索入口
                    NavigationLink(destination: SearchView()) {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 13))
                                .foregroundColor(T.ink3)
                            Text("搜索曲目、作曲家、乐器、体裁")
                                .font(.system(size: 13.5))
                                .foregroundColor(T.ink3)
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .frame(height: 40)
                        .background(T.card)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    // 三大专区
                    SectionHeader(title: "内容专区")
                        .padding(.horizontal, 16)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(Zone.allCases) { zone in
                            NavigationLink(destination: ZoneView(zone: zone)) {
                                ZoneCard(zone: zone)
                            }
                        }
                        NavigationLink(destination: CategoriesView()) {
                            ZoneCard(zone: nil)
                        }
                    }
                    .padding(.horizontal, 16)

                    // 推荐歌单
                    SectionHeader(title: "推荐歌单", action: "全部")
                        .padding(.horizontal, 16)

                    VStack(spacing: 12) {
                        ForEach(catalog.playlists.prefix(4)) { p in
                            NavigationLink(destination: PlaylistDetailView(playlist: p)) {
                                PlaylistRow(playlist: p)
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    // 最近在听
                    SectionHeader(title: "最近在听")
                        .padding(.horizontal, 16)

                    if store.recents.isEmpty {
                        EmptyHint(text: "还没有播放记录，去首页或专区挑一首吧")
                    } else {
                        VStack(spacing: 0) {
                            ForEach(Array(store.recents.prefix(5).enumerated()), id: \.element.uid) { idx, t in
                                NavigationLink(destination: TrackDetailView(track: t)) {
                                    TrackRow(track: t, index: idx)
                                }
                                .buttonStyle(.plain)
                                if idx < min(5, store.recents.count) - 1 {
                                    HLine().padding(.leading, 75)
                                }
                            }
                        }
                        .padding(.bottom, 30)
                    }
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("不正经音乐")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - 专区卡片

struct ZoneCard: View {
    let zone: Zone?

    var body: some View {
        let title = zone?.name ?? "分类浏览"
        let desc = zone?.subtitle ?? "8 个维度组合筛选"
        let card: String = zone?.rawValue == "classical" ? "c1"
            : zone?.rawValue == "folk" ? "c5"
            : zone?.rawValue == "fusion" ? "c4" : "c6"

        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: gradient(card), startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                Text(desc)
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.88))
                    .lineLimit(2)
            }
            .padding(14)
        }
        .frame(minHeight: 118)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private func gradient(_ c: String) -> [Color] {
        switch c {
        case "c1": return [Color(hex: 0x6E7FF3), Color(hex: 0x9B6BF3)]
        case "c5": return [Color(hex: 0xE0524A), Color(hex: 0xF08A7C)]
        case "c4": return [Color(hex: 0x7D5FFF), Color(hex: 0x5B8DEF)]
        default: return [Color(hex: 0x3E4A6B), Color(hex: 0x6E7FF3)]
        }
    }
}

// MARK: - 歌单行

struct PlaylistRow: View {
    let playlist: Playlist
    private let catalog = Catalog.shared

    var body: some View {
        NavigationLink(destination: PlaylistDetailView(playlist: playlist)) {
            HStack(spacing: 12) {
                CoverArt(seed: playlist.name, url: nil, card: playlist.cover, size: 56, radius: 12)
                VStack(alignment: .leading, spacing: 3) {
                    Text(playlist.name)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(T.ink)
                        .lineLimit(1)
                    Text(playlist.desc)
                        .font(.system(size: 11.5))
                        .foregroundColor(T.ink2)
                        .lineLimit(1)
                    Text("\(playlist.workIDs.count) 首")
                        .font(.system(size: 11))
                        .foregroundColor(T.ink3)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 13))
                    .foregroundColor(T.ink3)
            }
            .padding(12)
            .background(T.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}
