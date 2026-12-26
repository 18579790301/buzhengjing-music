import SwiftUI

struct KnowledgeView: View {
    let trackId: String
    @EnvironmentObject var store: Store
    private var track: Track? { store.track(id: trackId) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let t = track {
                    Text(t.titleCn).font(.system(size: 20, weight: .bold))
                    Text(t.titleOriginal ?? "").font(.system(size: 12)).foregroundColor(.sub)

                    HStack(spacing: 8) {
                        tag(t.country); tag(t.period); tag(t.genre); tag(t.instrumentText)
                    }

                    card(title: "作品简介") { Text(t.summary ?? "").font(.system(size: 13)).foregroundColor(.sub) }
                    card(title: "创作背景") { Text(t.background ?? "").font(.system(size: 13)).foregroundColor(.sub) }

                    if let points = t.listeningPoints, !points.isEmpty {
                        card(title: "推荐聆听点") {
                            VStack(alignment: .leading, spacing: 6) {
                                ForEach(points, id: \.self) { p in Text("· \(p)") }
                            }.font(.system(size: 13)).foregroundColor(.sub)
                        }
                    }

                    if let segs = t.famousSegments, !segs.isEmpty {
                        SectionTitle(title: "分段聆听提示")
                        ForEach(segs) { s in
                            HStack(spacing: 12) {
                                Text(formatDuration(s.t)).foregroundColor(.brand).font(.system(size: 13, weight: .semibold))
                                Text(s.label ?? "").font(.system(size: 13))
                                Spacer()
                            }.padding(.horizontal, 16).padding(.vertical, 8)
                        }
                    }

                    SectionTitle(title: "关联推荐")
                    ForEach(t.related ?? [], id: \.self) { rid in
                        if let r = store.track(id: rid) {
                            Button { store.play(r, queue: store.tracks) } label: { TrackRow(track: r) }.padding(.horizontal, 16)
                        }
                    }

                    Divider()
                    if let c = store.composer(id: t.composerId) {
                        NavigationLink {
                            ComposerView(composerId: c.id)
                        } label: {
                            HStack { Image(systemName: "person"); Text(c.name); Spacer(); Image(systemName: "chevron.right") }
                        }.padding(16)
                    }
                    if let ins = store.instrument(id: t.instrument?.first) {
                        NavigationLink {
                            InstrumentView(instrumentId: ins.id)
                        } label: {
                            HStack { Image(systemName: "guitar"); Text(ins.name); Spacer(); Image(systemName: "chevron.right") }
                        }.padding(16)
                    }
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg)
        .navigationTitle("曲目知识")
    }

    private func tag(_ v: String?) -> some View {
        Text(v ?? "—").font(.system(size: 11)).padding(.horizontal, 10).padding(.vertical, 5)
            .background(Color.appBg).cornerRadius(8).foregroundColor(.sub)
    }
    private func card(title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.system(size: 15, weight: .semibold))
            content()
        }.padding(16).background(Color.white).cornerRadius(18).padding(.horizontal, 16)
    }
}

struct ComposerView: View {
    let composerId: String
    @EnvironmentObject var store: Store
    private var composer: Composer? { store.composer(id: composerId) }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let c = composer {
                    HStack(spacing: 16) {
                        ZStack { Circle().fill(LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)).frame(width: 72, height: 72)
                            Text(String(c.name.prefix(1))).foregroundColor(.white).font(.system(size: 24, weight: .bold)) }
                        VStack(alignment: .leading) {
                            Text(c.name).font(.system(size: 20, weight: .bold))
                            Text("\(c.birthYear ?? "—")–\(c.deathYear ?? "—") · \(c.country ?? "—")").font(.system(size: 12)).foregroundColor(.sub)
                            Text(c.period ?? "").font(.system(size: 12)).foregroundColor(.sub)
                        }
                    }.padding(16)
                    card { Text(c.bio ?? "").font(.system(size: 13)).foregroundColor(.sub) }
                    SectionTitle(title: "代表作品")
                    ForEach(store.tracks.filter { $0.composerId == composerId }) { t in
                        Button { store.play(t, queue: store.tracks) } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                    }
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg).navigationTitle("作曲家")
    }
    private func card(@ViewBuilder content: () -> some View) -> some View {
        content().padding(16).background(Color.white).cornerRadius(18).padding(.horizontal, 16)
    }
}

struct InstrumentView: View {
    let instrumentId: String
    @EnvironmentObject var store: Store
    private var instrument: Instrument? { store.instrument(id: instrumentId) }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let ins = instrument {
                    HStack(spacing: 16) {
                        RoundedRectangle(cornerRadius: 22).fill(LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)).frame(width: 72, height: 72)
                            .overlay(Image(systemName: "guitar").foregroundColor(.white))
                        VStack(alignment: .leading) {
                            Text(ins.name).font(.system(size: 20, weight: .bold))
                            Text(ins.family ?? "").font(.system(size: 12)).foregroundColor(.sub)
                        }
                    }.padding(16)
                    card { Text(ins.timbre ?? "").font(.system(size: 13)).foregroundColor(.sub) }
                    SectionTitle(title: "常见作品")
                    ForEach(store.tracks.filter { $0.instrument?.contains(instrumentId) == true }) { t in
                        Button { store.play(t, queue: store.tracks) } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                    }
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg).navigationTitle("乐器")
    }
    private func card(@ViewBuilder content: () -> some View) -> some View {
        content().padding(16).background(Color.white).cornerRadius(18).padding(.horizontal, 16)
    }
}
