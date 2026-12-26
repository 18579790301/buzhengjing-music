import SwiftUI

struct ZoneView: View {
    let zone: String
    @EnvironmentObject var store: Store
    private var list: [Track] { store.zoneTracks(zone) }

    private var title: String {
        switch zone {
        case "classical": return "西方古典"
        case "folk": return "中国民乐"
        case "fusion": return "中西融合"
        default: return "专区"
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                RoundedRectangle(cornerRadius: 22)
                    .fill(coverGradient(zone == "folk" ? "c5" : zone == "fusion" ? "c4" : "c6"))
                    .frame(height: 100)
                    .overlay(alignment: .leading) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(title).font(.system(size: 20, weight: .bold)).foregroundColor(.white)
                            Text("全部作品 · \(list.count)").font(.system(size: 12)).foregroundColor(.white.opacity(0.9))
                        }.padding(20)
                    }
                .padding(.horizontal, 16)

                SectionTitle(title: "全部作品", more: "播放全部")
                ForEach(list) { t in
                    Button {
                        store.play(t, queue: list)
                    } label: { TrackRow(track: t) }.padding(.horizontal, 16)
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg)
        .navigationTitle(title)
    }
}
