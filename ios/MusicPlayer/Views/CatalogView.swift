import SwiftUI

struct CatalogView: View {
    @EnvironmentObject var store: Store
    @State private var zone = ""
    @State private var difficulty = ""
    @State private var keyword = ""

    private var filtered: [Track] {
        store.tracks.filter { t in
            if !zone.isEmpty && t.zone != zone { return false }
            if !difficulty.isEmpty && t.difficulty != difficulty { return false }
            if !keyword.isEmpty {
                let hay = "\(t.titleCn) \(t.genre ?? "") \(t.period ?? "")"
                if !hay.localizedCaseInsensitiveContains(keyword) { return false }
            }
            return true
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass").foregroundColor(.sub)
                    TextField("曲名、作曲家、体裁、乐器", text: $keyword)
                }
                .padding(12).background(Color.white).cornerRadius(14)
                .padding(.horizontal, 16)

                chips(title: "板块", options: ["", "classical", "folk", "fusion"], selection: $zone, labels: ["全部", "西方古典", "中国民乐", "中西融合"])
                chips(title: "难度", options: ["", "入门级", "进阶级", "深度赏析级"], selection: $difficulty, labels: ["全部", "入门级", "进阶级", "深度赏析级"])

                SectionTitle(title: "筛选结果 · \(filtered.count)")
                ForEach(filtered) { t in
                    Button { store.play(t, queue: filtered) } label: { TrackRow(track: t) }
                        .padding(.horizontal, 16)
                }
                if filtered.isEmpty {
                    Text("没有符合条件的曲目，可放宽筛选").foregroundColor(.sub).padding(16)
                }
            }.padding(.bottom, 20)
        }
        .background(Color.appBg)
        .navigationTitle("分类浏览")
    }

    private func chips(title: String, options: [String], selection: Binding<String>, labels: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.system(size: 12)).foregroundColor(.sub).padding(.horizontal, 16)
            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(Array(zip(options, labels)), id: \.0) { opt, label in
                        Button {
                            selection.wrappedValue = opt
                        } label: {
                            Text(label)
                                .padding(.horizontal, 13).padding(.vertical, 7)
                                .background(selection.wrappedValue == opt ? Color.ink : Color.white)
                                .foregroundColor(selection.wrappedValue == opt ? .white : .ink)
                                .cornerRadius(18)
                        }
                    }
                }.padding(.horizontal, 16)
            }
        }
    }
}
