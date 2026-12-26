import SwiftUI

struct LearnView: View {
    private let catalog = Catalog.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    // 学习概览
                    VStack(alignment: .leading, spacing: 8) {
                        Text("从听得懂，到听得进去")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(T.ink)
                        Text("按章节循序渐进：认识乐器、辨明体裁、对照中西，再做自己的聆听笔记。")
                            .font(.system(size: 13))
                            .foregroundColor(T.ink2)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(T.card)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    ForEach(catalog.learning) { chapter in
                        LearningRow(chapter: chapter)
                    }
                    .padding(.horizontal, 16)

                    // 乐器概览入口
                    SectionHeader(title: "常见乐器")
                        .padding(.horizontal, 16)
                    VStack(spacing: 0) {
                        ForEach(catalog.instruments, id: \.id) { inst in
                            NavigationLink(destination: InstrumentView(instrument: inst)) {
                                InstrumentRow(instrument: inst)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("学习")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct LearningRow: View {
    let chapter: LearningChapter

    private var icon: String {
        switch chapter.state {
        case "done": return "checkmark.circle.fill"
        case "doing": return "bookmark.circle.fill"
        default: return "circle"
        }
    }

    private var iconColor: Color {
        switch chapter.state {
        case "done": return T.blue
        case "doing": return T.purple
        default: return T.ink3
        }
    }

    var body: some View {
        NavigationLink(destination: ChapterDetailView(chapter: chapter)) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(iconColor)
                VStack(alignment: .leading, spacing: 3) {
                    Text(chapter.title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(T.ink)
                    Text(chapter.desc)
                        .font(.system(size: 11.5))
                        .foregroundColor(T.ink2)
                        .lineLimit(2)
                }
                Spacer()
            }
            .padding(14)
            .background(T.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
