import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 16) {
                        ZStack { Circle().fill(LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)).frame(width: 64, height: 64)
                            Text("客").foregroundColor(.white).font(.system(size: 24, weight: .bold)) }
                        VStack(alignment: .leading) {
                            Text("游客用户").font(.system(size: 18, weight: .bold))
                            Text("登录后同步收藏、歌单与学习进度").font(.system(size: 12)).foregroundColor(.sub)
                            Text("开发者：月亮维修工 · 一个喜欢音乐的人").font(.system(size: 11)).foregroundColor(.brand)
                        }
                        Spacer()
                        Button { } label: { Text("登录").padding(.horizontal, 18).padding(.vertical, 10).background(Color.white).cornerRadius(12) }
                    }.padding(16)

                    VStack(spacing: 0) {
                        NavigationLink { FavoritesView() } label: { menuRow(icon: "heart", title: "我的收藏") }
                        NavigationLink { HistoryView() } label: { menuRow(icon: "clock", title: "播放历史") }
                        NavigationLink { DiscoverView() } label: { menuRow(icon: "music.note", title: "我的歌单") }
                        NavigationLink { LearnView() } label: { menuRow(icon: "book", title: "学习记录") }
                        NavigationLink { DeveloperView() } label: { menuRow(icon: "wrench.and.screwdriver", title: "开发者", right: "月亮维修工") }
                    }.background(Color.white).cornerRadius(18).padding(.horizontal, 16)

                    Text("未登录时收藏、历史与学习进度保存在本地，重新打开仍然存在").font(.system(size: 12)).foregroundColor(.sub).padding(16)
                }
            }
            .background(Color.appBg)
            .navigationTitle("我的")
        }
    }

    private func menuRow(icon: String, title: String, right: String? = nil) -> some View {
        HStack(spacing: 14) {
            ZStack { RoundedRectangle(cornerRadius: 12).fill(Color.appBg).frame(width: 34, height: 34); Image(systemName: icon).foregroundColor(.ink) }
            Text(title).font(.system(size: 15))
            Spacer()
            if let right { Text(right).font(.system(size: 13)).foregroundColor(.sub) }
            Image(systemName: "chevron.right").foregroundColor(.sub)
        }.padding(15)
    }
}

struct FavoritesView: View {
    @EnvironmentObject var store: Store
    private var favTracks: [Track] { store.favorites.compactMap { store.track(id: $0) } }
    var body: some View {
        ScrollView {
            if favTracks.isEmpty {
                Text("还没有收藏的单曲，播放页或列表中点击心形即可收藏").foregroundColor(.sub).padding(40)
            } else {
                ForEach(favTracks) { t in
                    Button { store.play(t, queue: favTracks) } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                }
            }
        }.background(Color.appBg).navigationTitle("我的收藏")
    }
}

struct HistoryView: View {
    @EnvironmentObject var store: Store
    private var history: [Track] { store.history.compactMap { store.track(id: $0) } }
    var body: some View {
        ScrollView {
            if history.isEmpty {
                Text("暂无播放历史").foregroundColor(.sub).padding(40)
            } else {
                ForEach(history) { t in
                    Button { store.play(t, queue: history) } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                }
            }
        }.background(Color.appBg).navigationTitle("播放历史")
    }
}

struct DeveloperView: View {
    private let rows: [(String, String)] = [
        ("名字", "月亮维修工"),
        ("自我介绍", "一个喜欢音乐的人"),
        ("为什么做不正经音乐", "想做一个能边听边了解作品的中西音乐播放器：西方古典与中国民乐平等放在一起，点开就是完整的一首，不必注册、不被打扰。"),
        ("想说的话", "如果哪首曲子放不出来，那就是我还没修好，跟我说一声。"),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.offset) { idx, row in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(row.0).font(.system(size: 13, weight: .semibold)).foregroundColor(.ink)
                        Text(row.1).font(.system(size: 12)).foregroundColor(.sub).lineSpacing(3)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 12)
                    if idx < rows.count - 1 { Divider() }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
        }
        .background(Color.appBg)
        .navigationTitle("开发者")
    }
}
