import SwiftUI

@main
struct MusicPlayerApp: App {
    @StateObject private var store = Store()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .task { await store.loadAll() }
        }
    }
}

struct RootView: View {
    @EnvironmentObject var store: Store
    @State private var showPlayer = false

    var body: some View {
        VStack(spacing: 0) {
            TabView {
                HomeView()
                    .tabItem { Label("首页", systemImage: "house") }
                CatalogView()
                    .tabItem { Label("分类", systemImage: "square.grid.2x2") }
                DiscoverView()
                    .tabItem { Label("发现", systemImage: "music.note") }
                LearnView()
                    .tabItem { Label("学习", systemImage: "book") }
                ProfileView()
                    .tabItem { Label("我的", systemImage: "person") }
            }

            if let t = store.currentTrack {
                Button { showPlayer = true } label: {
                    HStack(spacing: 12) {
                        RoundedRectangle(cornerRadius: 10).fill(coverGradient(t.cover)).frame(width: 38, height: 38)
                            .overlay(Image(systemName: "music.note").foregroundColor(.white))
                        VStack(alignment: .leading) {
                            Text(t.titleCn).font(.system(size: 14, weight: .semibold)).lineLimit(1)
                            Text(store.composer(id: t.composerId)?.name ?? "").font(.system(size: 11)).foregroundColor(.sub)
                        }
                        Spacer()
                        Image(systemName: store.isPlaying ? "pause.fill" : "play.fill").foregroundColor(.ink)
                    }
                    .padding(14).background(Color.white)
                }
                .buttonStyle(.plain)
            }
        }
        .sheet(isPresented: $showPlayer) {
            PlayerView().environmentObject(store)
        }
    }
}
