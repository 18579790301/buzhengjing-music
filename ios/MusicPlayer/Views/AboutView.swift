import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("不正经音乐")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(T.ink)
                        Text("月亮维修工 · 一个喜欢音乐的人")
                            .font(.system(size: 13))
                            .foregroundColor(T.ink2)
                    }

                    block(title: "使用说明", lines: [
                        "本应用用于个人音乐学习与试听，帮助认识中外曲目、作曲家与乐器。",
                        "音频不随安装包内置，点开曲目时从公开网络音源在线拉取，听过的内容会缓存到本机，可随时一键清除。"
                    ])

                    block(title: "版权与授权", lines: [
                        "应用内的曲目、作曲家、乐器等信息为教学性质的整理，不代表官方资料。",
                        "在线音频版权归原权利人及音源平台所有；本应用不下载、不落地二次分发、不用于商业用途。",
                        "如认为内容涉及版权问题，请联系开发者下架对应内容。"
                    ])

                    block(title: "关于缓存", lines: [
                        "缓存的只是临时听过的音频文件，清除缓存不会删除你的收藏与歌单。",
                        "在「我的」页面可以查看缓存大小并一键清除。"
                    ])
                }
                .padding(16)
            }
            .background(T.bg.ignoresSafeArea())
            .navigationTitle("版权与授权说明")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }

    private func block(title: String, lines: [String]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(T.ink)
            ForEach(lines, id: \.self) { line in
                Text(line)
                    .font(.system(size: 13.5))
                    .foregroundColor(T.ink)
                    .lineLimit(nil)
            }
        }
        .padding(16)
        .background(T.card)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
