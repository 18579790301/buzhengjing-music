import SwiftUI

struct TrackDetailView: View {
    let track: Track
    @EnvironmentObject var player: PlayerEngine
    @EnvironmentObject var store: AppStore
    private let catalog = Catalog.shared

    private var composer: Composer? { catalog.composer(id: track.composerId) }
    private var related: [Track] { catalog.related(track.related) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // 头图与标题
                HStack(spacing: 16) {
                    CoverArt(seed: track.seed, url: track.cover, card: track.cover, size: 96, radius: 18)
                    VStack(alignment: .leading, spacing: 6) {
                        Text(track.title)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(T.ink)
                            .lineLimit(2)
                        if let c = track.composer, !c.isEmpty {
                            if let composer = composer {
                                NavigationLink(destination: ComposerView(composer: composer)) {
                                    Text(c)
                                        .font(.system(size: 13))
                                        .foregroundColor(T.blue)
                                }
                            } else {
                                Text(c)
                                    .font(.system(size: 13))
                                    .foregroundColor(T.ink2)
                            }
                        }
                        if let o = track.original, !o.isEmpty {
                            Text(o)
                                .font(.system(size: 11.5))
                                .foregroundColor(T.ink3)
                                .lineLimit(1)
                        }
                    }
                }

                // 标签
                chips

                // 操作
                HStack(spacing: 12) {
                    Button {
                        player.play(track: track, origin: track.title)
                    } label: {
                        Label("播放", systemImage: "play.fill")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(T.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    Button {
                        store.toggleFavorite(track)
                    } label: {
                        Image(systemName: store.isFavorite(track) ? "heart.fill" : "heart")
                            .font(.system(size: 18))
                            .foregroundColor(store.isFavorite(track) ? T.red : T.ink2)
                            .frame(width: 44, height: 44)
                            .background(T.bgGroup)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }

                if let s = track.summary, !s.isEmpty {
                    section(title: "作品简介", text: s)
                }
                if let b = track.background, !b.isEmpty {
                    section(title: "背景", text: b)
                }

                if !track.listening.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("聆听要点")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(T.ink)
                        ForEach(Array(track.listening.enumerated()), id: \.offset) { i, p in
                            HStack(alignment: .top, spacing: 8) {
                                Text("\(i + 1)")
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundColor(T.blue)
                                    .frame(width: 20, height: 20)
                                    .background(T.bgGroup)
                                    .clipShape(Circle())
                                Text(p)
                                    .font(.system(size: 13.5))
                                    .foregroundColor(T.ink)
                                    .lineLimit(nil)
                            }
                        }
                    }
                }

                if !track.segments.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("分段提示")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(T.ink)
                        ForEach(track.segments) { seg in
                            HStack(spacing: 10) {
                                Text(fmtTime(Double(seg.t)))
                                    .font(.system(size: 12, design: .rounded))
                                    .foregroundColor(T.ink2)
                                    .frame(width: 46, alignment: .leading)
                                Text(seg.label)
                                    .font(.system(size: 13))
                                    .foregroundColor(T.ink)
                            }
                        }
                    }
                }

                // 乐器入口
                let insts = catalog.instruments.filter { track.instrument.contains($0.name) }
                if !insts.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("使用乐器")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(T.ink)
                        ForEach(insts) { inst in
                            NavigationLink(destination: InstrumentView(instrument: inst)) {
                                InstrumentRow(instrument: inst)
                            }
                        }
                    }
                }

                if !related.isEmpty {
                    SectionHeader(title: "关联曲目")
                    VStack(spacing: 0) {
                        ForEach(Array(related.enumerated()), id: \.element.uid) { idx, t in
                            NavigationLink(destination: TrackDetailView(track: t)) {
                                TrackRow(track: t, index: idx)
                            }
                            .buttonStyle(.plain)
                            if idx < related.count - 1 { HLine().padding(.leading, 75) }
                        }
                    }
                }
            }
            .padding(16)
        }
        .background(T.bg.ignoresSafeArea())
        .navigationTitle("曲目详情")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder private var chips: some View {
        let tags = [track.period, track.genre, track.difficulty, track.key, track.country]
            .compactMap { $0 }.filter { !$0.isEmpty }
        let inst = track.instrument
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(tags + inst, id: \.self) { v in
                    ChipView(text: v, on: false)
                }
            }
        }
    }

    private func section(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(T.ink)
            Text(text)
                .font(.system(size: 13.5))
                .foregroundColor(T.ink)
                .lineLimit(nil)
        }
    }
}
