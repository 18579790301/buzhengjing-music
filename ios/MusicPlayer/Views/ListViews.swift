import SwiftUI

struct DiscoverView: View {
    @EnvironmentObject var store: Store
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(store.playlists) { p in
                    NavigationLink {
                        PlaylistView(playlist: p)
                    } label: {
                        HStack(spacing: 12) {
                            RoundedRectangle(cornerRadius: 14).fill(coverGradient(p.cover)).frame(width: 54, height: 54)
                                .overlay(Image(systemName: "music.note").foregroundColor(.white))
                            VStack(alignment: .leading) {
                                Text(p.name).font(.system(size: 15, weight: .semibold))
                                Text(p.desc ?? "").font(.system(size: 12)).foregroundColor(.sub)
                            }
                            Spacer()
                            Image(systemName: "chevron.right").foregroundColor(.sub)
                        }.padding(.horizontal, 16)
                    }
                }
            }.padding(.top, 16)
        }
        .background(Color.appBg)
        .navigationTitle("发现 · 歌单")
    }
}

struct PlaylistView: View {
    let playlist: Playlist
    @EnvironmentObject var store: Store
    private var tracks: [Track] {
        (playlist.tracks ?? []).compactMap { store.track(id: $0) }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                RoundedRectangle(cornerRadius: 22)
                    .fill(coverGradient(playlist.cover))
                    .frame(height: 100)
                    .overlay(alignment: .leading) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(playlist.name).font(.system(size: 20, weight: .bold)).foregroundColor(.white)
                            Text("\(playlist.desc ?? "") · \(tracks.count) 首").font(.system(size: 12)).foregroundColor(.white.opacity(0.9))
                        }.padding(20)
                    }.padding(.horizontal, 16)

                Button {
                    if let first = tracks.first { store.play(first, queue: tracks) }
                } label: {
                    HStack { Spacer(); Text("播放全部").foregroundColor(.white); Spacer() }
                        .padding(14).background(Color.brand).cornerRadius(16)
                }.padding(.horizontal, 16)

                ForEach(tracks) { t in
                    Button { store.play(t, queue: tracks) } label: { TrackRow(track: t) }
                        .padding(.horizontal, 16)
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg)
        .navigationTitle("歌单")
    }
}

struct SearchView: View {
    @EnvironmentObject var store: Store
    @State private var keyword = ""
    private var results: [Track] {
        guard !keyword.isEmpty else { return [] }
        return store.tracks.filter { t in
            let hay = "\(t.titleCn) \(t.titleOriginal ?? "") \(t.genre ?? "") \(store.composer(id: t.composerId)?.name ?? "") \(t.instrumentText)"
            return hay.localizedCaseInsensitiveContains(keyword)
        }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass").foregroundColor(.sub)
                    TextField("曲名、作曲家、乐器、体裁", text: $keyword)
                }.padding(12).background(Color.white).cornerRadius(14).padding(.horizontal, 16)

                if keyword.isEmpty {
                    Text("输入关键词搜索，支持曲名、外文原名、作曲家、乐器与体裁").foregroundColor(.sub).padding(16)
                } else {
                    Text("找到 \(results.count) 个结果").font(.system(size: 12)).foregroundColor(.sub).padding(.horizontal, 16)
                    ForEach(results) { t in
                        Button { store.play(t, queue: results) } label: { TrackRow(track: t) }
                            .padding(.horizontal, 16)
                    }
                }
            }.padding(.top, 16)
        }
        .background(Color.appBg)
        .navigationTitle("搜索")
    }
}

struct LearnView: View {
    private let chapters: [(String, String, String)] = [
        ("认识声音、旋律、节奏与音色", "最基础的音乐要素", "done"),
        ("认识常见西洋乐器", "弓弦、键盘与乐队编制", "done"),
        ("认识常见中国民族乐器", "拉弦、弹拨与吹管", "doing"),
        ("认识交响曲、协奏曲、奏鸣曲等体裁", "不同音乐形式与结构", "todo"),
        ("按历史时期聆听西方音乐", "巴洛克到浪漫主义", "todo"),
        ("了解中国传统音乐与地方流派", "文人、民间与戏曲音乐", "todo"),
        ("进行中西音乐对比聆听", "从旋律、乐器到结构", "todo"),
        ("从经典片段过渡到完整作品", "由熟悉旋律进入完整聆听", "todo"),
    ]
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(Array(chapters.enumerated()), id: \.offset) { idx, ch in
                    HStack(spacing: 14) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12).fill(ch.2 == "done" ? Color.brand : Color.white)
                                .frame(width: 34, height: 34)
                            if ch.2 == "done" { Image(systemName: "checkmark").foregroundColor(.white) }
                            else { Text("\(idx+1)").font(.system(size: 13, weight: .semibold)) }
                        }
                        VStack(alignment: .leading) {
                            Text(ch.0).font(.system(size: 14, weight: .semibold))
                            Text(ch.1).font(.system(size: 11)).foregroundColor(.sub)
                        }
                        Spacer()
                        Text(ch.2 == "done" ? "已完成" : ch.2 == "doing" ? "学习中" : "未开始")
                            .font(.system(size: 11)).foregroundColor(.sub)
                    }.padding(14)
                }
            }.padding(16)
        }
        .background(Color.appBg)
        .navigationTitle("入门学习路径")
    }
}
