import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: Store
    private let zones: [(key: String, name: String, desc: String, cover: String)] = [
        ("classical", "西方古典", "巴洛克 · 古典 · 浪漫 · 印象派", "c6"),
        ("folk", "中国民乐", "独奏 · 合奏 · 民歌与戏曲器乐", "c5"),
        ("fusion", "中西融合", "中西乐器与曲式的结合", "c4"),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    NavigationLink {
                        SearchView()
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass").foregroundColor(.sub)
                            Text("搜索曲目、作曲家、乐器、体裁").foregroundColor(.sub)
                            Spacer()
                        }
                        .padding(12)
                        .background(Color.white)
                        .cornerRadius(14)
                    }

                    RoundedRectangle(cornerRadius: 22)
                        .fill(coverGradient("c1"))
                        .frame(height: 110)
                        .overlay(alignment: .leading) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("每日精选").font(.system(size: 20, weight: .bold)).foregroundColor(.white)
                                Text("从一首辨识度高的经典作品开始").font(.system(size: 12)).foregroundColor(.white.opacity(0.9))
                            }.padding(20)
                        }

                    SectionTitle(title: "三大内容入口")
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(zones, id: \.key) { z in
                            NavigationLink {
                                ZoneView(zone: z.key)
                            } label: {
                                ZStack(alignment: .topLeading) {
                                    coverGradient(z.cover).cornerRadius(18)
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(z.name).font(.system(size: 16, weight: .semibold)).foregroundColor(.white)
                                        Text(z.desc).font(.system(size: 11)).foregroundColor(.white.opacity(0.88))
                                    }.padding(16)
                                }
                                .frame(minHeight: 120)
                            }
                        }
                        NavigationLink {
                            CatalogView()
                        } label: {
                            ZStack(alignment: .topLeading) {
                                coverGradient("c6").cornerRadius(18)
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("分类浏览").font(.system(size: 16, weight: .semibold)).foregroundColor(.white)
                                    Text("多维度组合筛选").font(.system(size: 11)).foregroundColor(.white.opacity(0.88))
                                }.padding(16)
                            }.frame(minHeight: 120)
                        }
                    }
                    .padding(.horizontal, 16)

                    SectionTitle(title: "歌单推荐", more: "全部")
                    ForEach(store.playlists.prefix(3), id: \.id) { p in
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

                    SectionTitle(title: "最近播放")
                    let recent = store.history.compactMap { store.track(id: $0) }
                    if recent.isEmpty {
                        Text("还没有播放记录，去挑一首吧").foregroundColor(.sub).font(.system(size: 13)).padding(16)
                    } else {
                        ForEach(recent.prefix(4), id: \.id) { t in
                            Button {
                                store.play(t, queue: store.tracks)
                            } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                        }
                    }
                }
                .padding(.bottom, 20)
            }
            .background(Color.appBg)
            .navigationTitle("今日听学")
        }
    }
}
