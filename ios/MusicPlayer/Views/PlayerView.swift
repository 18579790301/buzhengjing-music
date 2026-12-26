import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var player: PlayerEngine
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .top) {
            T.bg.ignoresSafeArea()

            VStack(spacing: 22) {
                // 顶部关闭
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.down")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(T.ink)
                    }
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                if let t = player.current {
                    CoverArt(seed: t.seed, url: t.cover, card: t.cover, size: 260, radius: 26)
                        .padding(.horizontal, 32)

                    VStack(spacing: 6) {
                        Text(t.title)
                            .font(.system(size: 19, weight: .bold))
                            .foregroundColor(T.ink)
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                        Text(t.composer ?? t.artist)
                            .font(.system(size: 13))
                            .foregroundColor(T.ink2)
                    }
                    .padding(.horizontal, 24)

                    // 进度
                    VStack(spacing: 6) {
                        Slider(value: Binding(
                            get: { player.progress },
                            set: { player.seek(fraction: player.duration > 0 ? $0 / player.duration : 0) }
                        ), in: 0...max(player.duration, 1))
                        .tint(T.blue)
                        HStack {
                            Text(fmtTime(player.progress))
                            Spacer()
                            Text(fmtTime(player.duration))
                        }
                        .font(.system(size: 11.5))
                        .foregroundColor(T.ink2)
                    }
                    .padding(.horizontal, 24)

                    // 控制
                    HStack(spacing: 34) {
                        Button { player.setShuffle(!player.shuffle) } label: {
                            Image(systemName: "shuffle")
                                .font(.system(size: 18))
                                .foregroundColor(player.shuffle ? T.blue : T.ink3)
                        }
                        .buttonStyle(.plain)

                        Button { player.prev() } label: {
                            Image(systemName: "backward.fill")
                                .font(.system(size: 26))
                                .foregroundColor(T.ink)
                        }
                        .buttonStyle(.plain)

                        Button { player.toggle() } label: {
                            ZStack {
                                Circle()
                                    .fill(T.blue)
                                    .frame(width: 72, height: 72)
                                if player.isLoading {
                                    ProgressView().tint(.white).scaleEffect(1.1)
                                } else {
                                    Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                                        .font(.system(size: 26, weight: .semibold))
                                        .foregroundColor(.white)
                                        .offset(x: player.isPlaying ? 0 : 3)
                                }
                            }
                        }
                        .buttonStyle(.plain)

                        Button { player.next() } label: {
                            Image(systemName: "forward.fill")
                                .font(.system(size: 26))
                                .foregroundColor(T.ink)
                        }
                        .buttonStyle(.plain)

                        Button { player.cycleMode() } label: {
                            Image(systemName: player.mode == .single ? "repeat.1" : "repeat")
                                .font(.system(size: 18))
                                .foregroundColor(player.mode == .order ? T.ink3 : T.blue)
                        }
                        .buttonStyle(.plain)
                    }

                    if let err = player.errorText {
                        Text(err)
                            .font(.system(size: 12))
                            .foregroundColor(T.red)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }
                } else {
                    EmptyHint(text: "还没有在播放的曲目")
                }

                Spacer()
            }
        }
    }
}
