import SwiftUI
import UIKit

@main
struct BuzhengjingApp: App {
    @StateObject private var player = PlayerEngine.shared
    @StateObject private var store = AppStore.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(player)
                .environmentObject(store)
                .preferredColorScheme(.light)
                .onAppear {
                    UIApplication.shared.isIdleTimerDisabled = false
                }
        }
    }
}

struct RootView: View {
    @EnvironmentObject var player: PlayerEngine
    @EnvironmentObject var store: AppStore

    @State private var tab: Int = 0
    @State private var showPlayer = false

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $tab) {
                HomeView()
                    .tabItem { Label("首页", systemImage: "house") }
                    .tag(0)
                CategoriesView()
                    .tabItem { Label("分类", systemImage: "square.grid.2x2") }
                    .tag(1)
                DiscoverView()
                    .tabItem { Label("发现", systemImage: "music.note") }
                    .tag(2)
                LearnView()
                    .tabItem { Label("学习", systemImage: "book") }
                    .tag(3)
                ProfileView()
                    .tabItem { Label("我的", systemImage: "person") }
                    .tag(4)
            }
            .tint(T.blue)

            if player.current != nil {
                MiniPlayer { showPlayer = true }
                    .padding(.horizontal, 10)
                    .padding(.bottom, 49)
            }
        }
        .fullScreenCover(isPresented: $showPlayer) {
            PlayerView()
                .environmentObject(player)
                .environmentObject(store)
        }
        .overlay(alignment: .top) {
            ToastView(text: store.toast)
        }
        .onChange(of: player.current?.uid) { _ in
            if let t = player.current {
                store.notePlayed(t)
            }
        }
    }
}

// MARK: - 迷你播放条

struct MiniPlayer: View {
    @EnvironmentObject var player: PlayerEngine
    var onTap: () -> Void

    var body: some View {
        if let t = player.current {
            HStack(spacing: 10) {
                CoverArt(seed: t.seed, url: t.cover, card: t.cover, size: 42, radius: 10)

                VStack(alignment: .leading, spacing: 1) {
                    Text(t.title)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(T.ink)
                        .lineLimit(1)
                    Text(t.composer ?? t.artist)
                        .font(.system(size: 11))
                        .foregroundColor(T.ink2)
                        .lineLimit(1)
                }

                Spacer(minLength: 4)

                Button {
                    player.toggle()
                } label: {
                    if player.isLoading {
                        ProgressView().scaleEffect(0.72).frame(width: 26, height: 26)
                    } else {
                        Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(T.ink)
                            .frame(width: 26, height: 26)
                    }
                }
                .buttonStyle(.plain)

                Button {
                    player.next()
                } label: {
                    Image(systemName: "forward.end.fill")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(T.ink)
                        .frame(width: 26, height: 26)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 8)
            .padding(.trailing, 4)
            .frame(height: 58)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .shadow(color: Color(hex: 0x101428).opacity(0.14), radius: 12, x: 0, y: 5)
            .contentShape(Rectangle())
            .onTapGesture { onTap() }
        }
    }
}

// MARK: - 提示条

struct ToastView: View {
    let text: String?
    @EnvironmentObject var store: AppStore

    var body: some View {
        Group {
            if let text = text {
                Text(text)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(T.ink.opacity(0.92))
                    .clipShape(Capsule())
                    .padding(.top, 8)
                    .onAppear {
                        let captured = text
                        Task { @MainActor in
                            try? await Task.sleep(nanoseconds: 1_900_000_000)
                            if store.toast == captured { store.toast = nil }
                        }
                    }
            }
        }
    }
}
