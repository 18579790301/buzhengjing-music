import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var store: Store
    @State private var progress: Double = 0

    var body: some View {
        NavigationStack {
        VStack(spacing: 20) {
            if let t = store.currentTrack {
                RoundedRectangle(cornerRadius: 30)
                    .fill(coverGradient(t.cover))
                    .frame(width: 250, height: 250)
                    .overlay(Image(systemName: "music.note").font(.system(size: 80)).foregroundColor(.white))
                    .shadow(radius: 25)

                VStack(spacing: 4) {
                    Text(t.titleCn).font(.system(size: 21, weight: .bold))
                    Text("\(store.composer(id: t.composerId)?.name ?? "—") · \(t.genre ?? "—") · \(t.period ?? "—")")
                        .font(.system(size: 13)).foregroundColor(.sub)
                }

                Button {
                    store.toggleFav(t.id)
                } label: {
                    Image(systemName: "heart.fill")
                        .foregroundColor(store.favorites.contains(t.id) ? .favorite : .sub)
                }

                VStack(spacing: 8) {
                    Slider(value: $progress, in: 0...1)
                    HStack {
                        Text(formatDuration(Int(progress * Double(t.durationSeconds ?? 0)))).font(.system(size: 11)).foregroundColor(.sub)
                        Spacer()
                        Text(formatDuration(t.durationSeconds)).font(.system(size: 11)).foregroundColor(.sub)
                    }
                }.padding(.horizontal, 26)

                HStack(spacing: 28) {
                    Image(systemName: "shuffle").foregroundColor(.sub)
                    Button { step(-1) } label: { Image(systemName: "backward.fill").font(.system(size: 26)) }
                    Button { store.togglePlay() } label: {
                        ZStack {
                            Circle().fill(Color.ink).frame(width: 64, height: 64)
                            Image(systemName: store.isPlaying ? "pause.fill" : "play.fill")
                                .foregroundColor(.white).font(.system(size: 28))
                        }
                    }
                    Button { step(1) } label: { Image(systemName: "forward.fill").font(.system(size: 26)) }
                    Image(systemName: "repeat").foregroundColor(.sub)
                }

                NavigationLink {
                    KnowledgeView(trackId: t.id)
                } label: {
                    HStack { Spacer(); Text("查看这首作品的知识").foregroundColor(.ink); Spacer() }
                        .padding(14).background(Color.white).cornerRadius(16)
                }.padding(.horizontal, 26)
            } else {
                Text("先选一首曲目开始播放").foregroundColor(.sub)
            }
        }
        .background(Color.appBg)
        .navigationTitle("正在播放")
        }
    }

    private func step(_ dir: Int) {
        guard !store.queue.isEmpty else { return }
        let ids = store.queue.compactMap { $0.id }
        guard let idx = ids.firstIndex(of: store.currentTrack?.id ?? "") else { return }
        let next = (idx + dir + ids.count) % ids.count
        if let t = store.track(id: ids[next]) { store.play(t, queue: store.queue) }
    }
}
