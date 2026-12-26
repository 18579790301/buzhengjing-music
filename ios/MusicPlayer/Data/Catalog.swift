import Foundation

/// 内置听学清单：只放元数据，音频不随包，点播时按曲名 + 作曲家在线检索。
struct Catalog {
    static let shared = Catalog()

    // MARK: - 曲目

    let tracks: [Track] = [
        // —— 西方古典 ——
        Track(uid: "cat:t1", title: "月光奏鸣曲 · 第一乐章", artist: "贝多芬", album: "古典钢琴", duration: 200, source: .kuwo, rawID: "", cover: "c1",
              original: "Sonata No.14 “Mondschein”", composerId: "c_beth", composer: "贝多芬", country: "德国", period: "古典主义", genre: "奏鸣曲", instrument: ["钢琴"], mood: ["忧郁", "宁静"], scene: ["睡前放松", "阅读"], difficulty: "入门级", key: "升 C 小调", zone: "classical",
              summary: "贝多芬最广为人知的钢琴奏鸣曲之一，第一乐章以缓慢摇曳的分解和弦与沉思般的旋律著称。",
              background: "作于 1801 年，题献给朱丽叶塔·圭恰迪尔；“月光”之名来自后人对第一乐章氛围的形容。",
              listening: ["聆听左手持续摇曳的分解和弦", "注意旋律线条如何在和声上漂浮", "感受乐章由宁静到情绪起伏的变化"],
              segments: [Segment(t: 0, label: "主题首次出现"), Segment(t: 48, label: "情绪略微上扬"), Segment(t: 120, label: "再现主题")],
              related: ["t2", "t3"]),
        Track(uid: "cat:t2", title: "致爱丽丝", artist: "贝多芬", album: "古典钢琴", duration: 180, source: .kuwo, rawID: "", cover: "c2",
              original: "Für Elise", composerId: "c_beth", composer: "贝多芬", country: "德国", period: "古典主义", genre: "钢琴小品", instrument: ["钢琴"], mood: ["温柔", "明亮"], scene: ["下午茶", "入门听赏"], difficulty: "入门级", key: "A 小调", zone: "classical",
              summary: "一首轻快灵动的钢琴小品，回旋曲式结构，旋律朴素亲切。",
              background: "创作于 1810 年，题献对象“爱丽丝”的身份后世众说纷纭。",
              listening: ["辨识回旋曲主题的反复出现", "注意左右手音色的对话", "体会轻快节奏与抒情段落的对比"],
              segments: [Segment(t: 0, label: "主题进入"), Segment(t: 60, label: "对比中段"), Segment(t: 120, label: "主题再现")],
              related: ["t1"]),
        Track(uid: "cat:t3", title: "G 弦上的咏叹调", artist: "巴赫", album: "管弦乐", duration: 250, source: .kuwo, rawID: "", cover: "c3",
              original: "Air on the G String", composerId: "c_bach", composer: "巴赫", country: "德国", period: "巴洛克", genre: "管弦乐作品", instrument: ["管弦乐队"], mood: ["宁静", "庄严"], scene: ["冥想", "艺术欣赏"], difficulty: "入门级", key: "D 大调", zone: "classical",
              summary: "取自巴赫第三管弦乐组曲，后被改编为仅用 G 弦演奏的著名咏叹调。",
              background: "原为乐队作品，19 世纪末经奥古斯特·威廉密改编为大提琴与钢琴版本。",
              listening: ["听绵长舒展的旋律线条", "感受和声的平稳推进", "注意声部之间的衬托关系"],
              segments: [Segment(t: 0, label: "咏叹主题"), Segment(t: 90, label: "情绪延伸"), Segment(t: 180, label: "主题再现")],
              related: ["t4"]),
        Track(uid: "cat:t4", title: "天鹅", artist: "圣桑", album: "室内乐", duration: 250, source: .kuwo, rawID: "", cover: "c4",
              original: "Le Cygne", composerId: "c_saint", composer: "圣桑", country: "法国", period: "浪漫主义", genre: "室内乐", instrument: ["大提琴", "钢琴"], mood: ["宁静", "悠远"], scene: ["冥想", "睡前放松"], difficulty: "入门级", key: "C 大调", zone: "classical",
              summary: "《动物狂欢节》中最著名的一曲，大提琴如歌的旋律如天鹅浮游水面。",
              background: "作于 1886 年，是圣桑生前唯一允许公开演出的狂欢节选段。",
              listening: ["听大提琴歌唱般的连奏", "钢琴伴奏如水波荡漾", "体会旋律的起伏与呼吸"],
              segments: [Segment(t: 0, label: "主题呈现"), Segment(t: 100, label: "中段展开"), Segment(t: 190, label: "结尾渐弱")],
              related: ["t3"]),
        Track(uid: "cat:t5", title: "小夜曲 · 第一乐章", artist: "莫扎特", album: "弦乐", duration: 330, source: .kuwo, rawID: "", cover: "c6",
              original: "Eine kleine Nachtmusik K.527", composerId: "c_mozart", composer: "莫扎特", country: "奥地利", period: "古典主义", genre: "小夜曲", instrument: ["弦乐"], mood: ["欢乐", "明亮"], scene: ["用餐", "下午茶"], difficulty: "入门级", key: "G 大调", zone: "classical",
              summary: "莫扎特最具代表性的弦乐小夜曲，结构轻盈明快。",
              background: "完成于 1787 年，是古典主义娱乐性管弦乐的典范。",
              listening: ["辨识弦乐齐奏的主题", "注意旋律与伴奏的分工", "感受古典时期的均衡与优雅"],
              segments: [Segment(t: 0, label: "主题齐奏"), Segment(t: 80, label: "第二主题"), Segment(t: 200, label: "主题再现")],
              related: ["t1"]),
        Track(uid: "cat:t13", title: "夜曲 Op.9 No.2", artist: "肖邦", album: "古典钢琴", duration: 270, source: .kuwo, rawID: "", cover: "c1",
              original: "Nocturne Op.9 No.2", composerId: "c_chopin", composer: "肖邦", country: "波兰", period: "浪漫主义", genre: "夜曲", instrument: ["钢琴"], mood: ["温柔", "宁静"], scene: ["睡前放松", "阅读"], difficulty: "进阶级", key: "降 E 大调", zone: "classical",
              summary: "肖邦最著名的夜曲，旋律如人声般歌唱，装饰音细腻婉转。",
              background: "作于 1830 年前后，是浪漫主义钢琴夜曲的代表作品。",
              listening: ["听右手旋律的歌唱性", "注意华彩装饰音的处理", "体会左手分解和弦的支撑"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 90, label: "中段情绪推进"), Segment(t: 180, label: "主题再现")],
              related: ["t1"]),
        Track(uid: "cat:t14", title: "天鹅湖 · 场景音乐", artist: "柴可夫斯基", album: "芭蕾舞剧", duration: 260, source: .kuwo, rawID: "", cover: "c4",
              original: "Swan Lake Theme", composerId: "c_tchaikovsky", composer: "柴可夫斯基", country: "俄罗斯", period: "浪漫主义", genre: "芭蕾舞剧", instrument: ["管弦乐队"], mood: ["浪漫", "悠远"], scene: ["艺术欣赏", "冥想"], difficulty: "入门级", key: "——", zone: "classical",
              summary: "芭蕾舞剧《天鹅湖》最动人的主题，由双簧管与弦乐交织出天鹅的形象。",
              background: "作于 1875 年，是古典芭蕾舞剧音乐的巅峰之一。",
              listening: ["辨识双簧管奏出的主题", "听弦乐衬托的诗意氛围", "感受主题的抒情线条"],
              segments: [Segment(t: 0, label: "主题呈示"), Segment(t: 100, label: "展开"), Segment(t: 200, label: "再现")],
              related: ["t4"]),
        Track(uid: "cat:t15", title: "月光 · 德彪西", artist: "德彪西", album: "印象派", duration: 240, source: .kuwo, rawID: "", cover: "c3",
              original: "Clair de lune", composerId: "c_debussy", composer: "德彪西", country: "法国", period: "印象派", genre: "钢琴小品", instrument: ["钢琴"], mood: ["宁静", "悠远"], scene: ["冥想", "睡前放松"], difficulty: "进阶级", key: "——", zone: "classical",
              summary: "印象派代表作，钢琴音色如光影浮动，描绘月色下的朦胧景象。",
              background: "作于 1890 年前后，出自《贝加马斯克组曲》。",
              listening: ["听和声色彩的朦胧变化", "感受踏板造成的音色融合", "体会印象派不强调强拍的流动感"],
              segments: [Segment(t: 0, label: "月色初现"), Segment(t: 100, label: "色彩流动"), Segment(t: 180, label: "渐弱收束")],
              related: ["t1"]),
        Track(uid: "cat:t16", title: "四季 · 春（第一乐章）", artist: "维瓦尔第", album: "巴洛克协奏曲", duration: 280, source: .kuwo, rawID: "", cover: "c2",
              original: "Le quattro stagioni: La Primavera", composerId: "c_vivaldi", composer: "维瓦尔第", country: "意大利", period: "巴洛克", genre: "协奏曲", instrument: ["小提琴", "管弦乐队"], mood: ["明亮", "欢乐"], scene: ["艺术欣赏", "用餐"], difficulty: "入门级", key: "E 大调", zone: "classical",
              summary: "巴洛克标题音乐的典范，小提琴描绘鸟鸣、雷雨与春回大地。",
              background: "约作于 1723 年，附十四行诗说明每个段落的意象。",
              listening: ["听小提琴模仿鸟鸣", "辨识代表雷雨的乐段", "感受节奏的明快跳跃"],
              segments: [Segment(t: 0, label: "春回"), Segment(t: 90, label: "鸟鸣"), Segment(t: 180, label: "雷雨")],
              related: ["t3"]),
        Track(uid: "cat:t17", title: "舒伯特 · 小夜曲", artist: "舒伯特", album: "艺术歌曲", duration: 200, source: .kuwo, rawID: "", cover: "c5",
              original: "Ständchen", composerId: "c_schubert", composer: "舒伯特", country: "奥地利", period: "浪漫主义", genre: "艺术歌曲", instrument: ["钢琴", "人声"], mood: ["温柔", "悠远"], scene: ["睡前放松", "阅读"], difficulty: "入门级", key: "——", zone: "classical",
              summary: "舒伯特遗作歌曲集之一，吉他式分解和弦伴奏衬托深情旋律。",
              background: "作于 1828 年，是浪漫主义艺术歌曲的经典。",
              listening: ["听伴奏如吉他拨弦", "体会旋律的倾诉感", "注意歌曲的段落起伏"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 70, label: "中段"), Segment(t: 140, label: "再现")],
              related: ["t2"]),
        Track(uid: "cat:t18", title: "匈牙利舞曲 No.5", artist: "勃拉姆斯", album: "管弦乐", duration: 190, source: .kuwo, rawID: "", cover: "c6",
              original: "Ungarische Tänze No.5", composerId: "c_brahms", composer: "勃拉姆斯", country: "德国", period: "浪漫主义", genre: "舞曲", instrument: ["管弦乐队"], mood: ["激昂", "明亮"], scene: ["艺术欣赏", "下午茶"], difficulty: "入门级", key: "——", zone: "classical",
              summary: "节奏热烈、旋律鲜明的吉普赛风格舞曲，是勃拉姆斯最受欢迎的作品之一。",
              background: "最初为四手联弹钢琴，后改编为管弦乐。",
              listening: ["感受快速舞曲节奏", "辨识抒情中段与热烈段的对比", "体会节奏的顿挫"],
              segments: [Segment(t: 0, label: "热烈主题"), Segment(t: 80, label: "抒情中段"), Segment(t: 130, label: "再现")],
              related: ["t16"]),
        Track(uid: "cat:t19", title: "培尔·金特 · 晨景", artist: "格里格", album: "戏剧配乐", duration: 230, source: .kuwo, rawID: "", cover: "c3",
              original: "Morning Mood", composerId: "c_grieg", composer: "格里格", country: "挪威", period: "浪漫主义", genre: "戏剧配乐", instrument: ["管弦乐队"], mood: ["宁静", "明亮"], scene: ["冥想", "阅读"], difficulty: "入门级", key: "——", zone: "classical",
              summary: "描绘清晨日出与晨雾的清新配乐，木管与弦乐层层递进。",
              background: "出自 1876 年《培尔·金特》配乐。",
              listening: ["听木管奏出的晨光主题", "感受声部渐次叠加", "体会北欧自然的清冷色彩"],
              segments: [Segment(t: 0, label: "晨雾"), Segment(t: 90, label: "日出"), Segment(t: 170, label: "渐远")],
              related: ["t15"]),
        Track(uid: "cat:t20", title: "自新大陆 · 第二乐章", artist: "德沃夏克", album: "交响曲", duration: 390, source: .kuwo, rawID: "", cover: "c4",
              original: "Symphony No.9 „From the New World\" II", composerId: "c_dvorak", composer: "德沃夏克", country: "捷克", period: "浪漫主义", genre: "交响曲", instrument: ["管弦乐队"], mood: ["忧郁", "悠远"], scene: ["艺术欣赏", "阅读"], difficulty: "进阶级", key: "——", zone: "classical",
              summary: "著名的“念故乡”慢板，英国号独奏旋律深情动人。",
              background: "作于 1893 年，受美国生活与朗费罗诗作启发。",
              listening: ["辨识英国号独奏主题", "听弦乐铺陈的乡愁氛围", "体会主题再现时的情绪起伏"],
              segments: [Segment(t: 0, label: "引子"), Segment(t: 60, label: "英国号主题"), Segment(t: 200, label: "展开")],
              related: ["t14"]),
        Track(uid: "cat:t21", title: "降 E 大调即兴曲", artist: "舒伯特", album: "古典钢琴", duration: 210, source: .kuwo, rawID: "", cover: "c1",
              original: "Impromptu D.899 No.3", composerId: "c_schubert", composer: "舒伯特", country: "奥地利", period: "浪漫主义", genre: "钢琴小品", instrument: ["钢琴"], mood: ["温柔", "宁静"], scene: ["阅读", "下午茶"], difficulty: "进阶级", key: "——", zone: "classical",
              summary: "旋律流畅如歌的钢琴即兴曲，主题反复中带细腻变化。",
              background: "作于 1827 年，是舒伯特钢琴即兴曲的代表。",
              listening: ["听主题旋律的歌唱", "注意伴奏织体的流动性", "体会三段式的对比"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 80, label: "中段"), Segment(t: 150, label: "再现")],
              related: ["t17"]),

        // —— 中国民乐 ——
        Track(uid: "cat:t6", title: "二泉映月", artist: "华彦钧（阿炳）", album: "二胡独奏", duration: 360, source: .kuwo, rawID: "", cover: "c5",
              original: "传统二胡曲", composerId: "c_a", composer: "华彦钧（阿炳）", country: "中国大陆", period: "近现代整理", genre: "独奏曲", instrument: ["二胡"], mood: ["忧郁", "悠远"], scene: ["阅读", "艺术欣赏"], difficulty: "进阶级", key: "羽调式", zone: "folk",
              summary: "华彦钧创作并演奏的二胡名曲，旋律如泣如诉，意境深远。",
              background: "记录于 1950 年的录音，是近现代中国二胡音乐的代表曲目。",
              listening: ["听二胡音色的虚实变化", "体会旋律的叹息与起伏", "留意滑音与揉弦的表达"],
              segments: [Segment(t: 0, label: "主题呈示"), Segment(t: 90, label: "情绪展开"), Segment(t: 220, label: "高潮再现")],
              related: ["t8"]),
        Track(uid: "cat:t7", title: "高山流水", artist: "民间传统乐曲", album: "古琴曲", duration: 300, source: .kuwo, rawID: "", cover: "c3",
              original: "古琴曲", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "传统文人音乐", genre: "独奏曲", instrument: ["古琴"], mood: ["质朴", "悠远"], scene: ["冥想", "阅读"], difficulty: "深度赏析级", key: "宫调式", zone: "folk",
              summary: "古琴经典名曲，源自“知音”典故，描写山高水长的意境。",
              background: "曲谱流传于历代琴谱，不同流派打谱版本各异。",
              listening: ["区分散音、按音与泛音", "听段落对山水意境的描写", "体会留白与余韵"],
              segments: [Segment(t: 0, label: "山之巍峨"), Segment(t: 120, label: "水之奔流"), Segment(t: 220, label: "余韵收束")],
              related: ["t6"]),
        Track(uid: "cat:t8", title: "十面埋伏", artist: "民间传统乐曲", album: "琵琶武曲", duration: 270, source: .kuwo, rawID: "", cover: "c5",
              original: "琵琶武曲", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "传统器乐", genre: "独奏曲", instrument: ["琵琶"], mood: ["激昂", "庄严"], scene: ["艺术欣赏"], difficulty: "深度赏析级", key: "——", zone: "folk",
              summary: "著名琵琶武曲，以叙事手法描写楚汉相争的战场场面。",
              background: "清代琵琶谱已有记载，是传统琵琶大套武曲的代表。",
              listening: ["辨识琵琶模拟的鼓声与马蹄", "注意扫弦、轮指等技法", "听叙事段落的起承转合"],
              segments: [Segment(t: 0, label: "列阵"), Segment(t: 90, label: "激战"), Segment(t: 190, label: "尾声")],
              related: ["t7"]),
        Track(uid: "cat:t9", title: "茉莉花", artist: "民间传统乐曲", album: "江苏民歌", duration: 200, source: .kuwo, rawID: "", cover: "c2",
              original: "江苏民歌", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "民间音乐", genre: "民歌改编曲", instrument: ["笛子", "民乐合奏"], mood: ["温柔", "质朴"], scene: ["下午茶", "入门听赏"], difficulty: "入门级", key: "——", zone: "folk",
              summary: "流传极广的江苏民歌，旋律婉转优美，是中国民歌的代表之一。",
              background: "曲调在清代民间已流传，后被改编为多种器乐与合唱版本。",
              listening: ["熟记婉转的主旋律", "感受五声音阶的色彩", "体会乐句的呼吸感"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 70, label: "变奏"), Segment(t: 140, label: "再现")],
              related: ["t12"]),
        Track(uid: "cat:t22", title: "渔舟唱晚", artist: "民间传统乐曲", album: "古筝曲", duration: 280, source: .kuwo, rawID: "", cover: "c3",
              original: "传统古筝曲", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "传统器乐", genre: "独奏曲", instrument: ["古筝"], mood: ["宁静", "悠远"], scene: ["冥想", "阅读"], difficulty: "进阶级", key: "——", zone: "folk",
              summary: "古筝名曲，描绘夕阳映照万顷碧波、渔船归晚的画面。",
              background: "据传统乐曲改编，是中国古筝抒情曲的代表。",
              listening: ["听古筝流水般的刮奏", "体会由慢到快的节奏推进", "感受结尾的余韵"],
              segments: [Segment(t: 0, label: "夕阳江面"), Segment(t: 110, label: "渔舟归晚"), Segment(t: 200, label: "余韵")],
              related: ["t12"]),
        Track(uid: "cat:t23", title: "春江花月夜", artist: "民间传统乐曲", album: "民乐合奏曲", duration: 420, source: .kuwo, rawID: "", cover: "c4",
              original: "民族管弦乐", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "传统器乐", genre: "合奏曲", instrument: ["民乐合奏"], mood: ["宁静", "悠远"], scene: ["冥想", "艺术欣赏"], difficulty: "深度赏析级", key: "——", zone: "folk",
              summary: "民族管弦乐经典，以琵琶、古筝与管弦乐描绘月夜春江的意境。",
              background: "由传统琵琶曲《夕阳箫鼓》改编，分段标题富有诗意。",
              listening: ["辨识琵琶与古筝的对答", "听乐队层次的铺陈", "体会各段标题意境的流转"],
              segments: [Segment(t: 0, label: "江楼钟鼓"), Segment(t: 120, label: "月上东山"), Segment(t: 260, label: "归舟晚唱")],
              related: ["t22"]),

        // —— 中西融合 ——
        Track(uid: "cat:t10", title: "梁祝 · 小提琴协奏曲（节选）", artist: "何占豪、陈钢", album: "中西融合", duration: 600, source: .kuwo, rawID: "", cover: "c4",
              original: "Butterfly Lovers", composerId: "c_he", composer: "何占豪、陈钢", country: "中国大陆", period: "近现代创作民乐", genre: "协奏曲", instrument: ["小提琴", "管弦乐队"], mood: ["浪漫", "悲伤"], scene: ["艺术欣赏"], difficulty: "进阶级", key: "——", zone: "fusion",
              summary: "以中国民间故事为题材，用西方协奏曲形式写成的中西融合代表作。",
              background: "1959 年首演，将民族旋律与西方曲式、配器相结合。",
              listening: ["听小提琴代表的人物主题", "感受中西乐器的对话", "辨识爱情、冲突与化蝶段落"],
              segments: [Segment(t: 0, label: "主题呈示"), Segment(t: 150, label: "草台结拜"), Segment(t: 300, label: "抗婚冲突"), Segment(t: 450, label: "化蝶")],
              related: ["t11", "t9"]),
        Track(uid: "cat:t11", title: "钢琴版 · 茉莉花", artist: "民间传统乐曲", album: "中西融合", duration: 190, source: .kuwo, rawID: "", cover: "c1",
              original: "民歌钢琴改编", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "中西融合", genre: "民歌改编曲", instrument: ["钢琴"], mood: ["温柔", "宁静"], scene: ["睡前放松", "阅读"], difficulty: "入门级", key: "——", zone: "fusion",
              summary: "西洋钢琴演奏中国民歌，是“西方乐器演奏中国作品”的融合类型。",
              background: "由中国传统民歌旋律改编为钢琴独奏版本。",
              listening: ["听钢琴对民歌旋律的歌唱", "注意伴奏织体的衬托", "体会中西音色的结合"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 70, label: "变奏展开"), Segment(t: 140, label: "再现")],
              related: ["t9", "t12"]),
        Track(uid: "cat:t12", title: "渔舟唱晚（古筝与弦乐）", artist: "民间传统乐曲", album: "中西融合", duration: 300, source: .kuwo, rawID: "", cover: "c3",
              original: "传统曲改编", composerId: "c_folk", composer: "民间传统乐曲", country: "中国大陆", period: "中西融合", genre: "合奏曲", instrument: ["古筝", "弦乐"], mood: ["宁静", "悠远"], scene: ["冥想", "阅读"], difficulty: "进阶级", key: "——", zone: "fusion",
              summary: "民族乐器与西洋弦乐合作的融合版本，描写夕阳下渔舟归来的景象。",
              background: "传统古筝曲经重新配器，加入西洋弦乐声部衬托。",
              listening: ["听古筝的主奏线条", "感受弦乐的背景铺陈", "体会两段式的意境变化"],
              segments: [Segment(t: 0, label: "夕阳江面"), Segment(t: 120, label: "渔舟归晚"), Segment(t: 220, label: "余韵")],
              related: ["t7"]),
        Track(uid: "cat:t24", title: "二泉映月（二胡与弦乐）", artist: "华彦钧（阿炳）", album: "中西融合", duration: 340, source: .kuwo, rawID: "", cover: "c5",
              original: "二胡改编曲", composerId: "c_a", composer: "华彦钧（阿炳）", country: "中国大陆", period: "中西融合", genre: "合奏曲", instrument: ["二胡", "弦乐"], mood: ["忧郁", "悠远"], scene: ["阅读", "艺术欣赏"], difficulty: "进阶级", key: "羽调式", zone: "fusion",
              summary: "在二胡独奏基础上加入西洋弦乐衬托，丰富原作的情感层次。",
              background: "常见于民族管弦乐与中西融合改编版本。",
              listening: ["听二胡主题与弦乐的呼应", "感受配器加厚后的情绪", "体会旋律线条的保留"],
              segments: [Segment(t: 0, label: "主题"), Segment(t: 120, label: "展开"), Segment(t: 230, label: "再现")],
              related: ["t6"])
    ]

    // MARK: - 作曲家

    let composers: [Composer] = [
        Composer(id: "c_beth", name: "贝多芬", years: "1770–1827", country: "德国", period: "古典主义 · 早期浪漫", bio: "集古典主义之大成、开浪漫主义之先河的作曲家，创作跨越晚期古典与早期浪漫时期。", workIDs: ["t1", "t2"], related: ["c_bach"]),
        Composer(id: "c_bach", name: "巴赫", years: "1685–1750", country: "德国", period: "巴洛克", bio: "巴洛克音乐的集大成者，作品覆盖众赞歌、键盘、管弦乐与室内乐。", workIDs: ["t3"], related: ["c_beth"]),
        Composer(id: "c_saint", name: "圣桑", years: "1835–1921", country: "法国", period: "浪漫主义", bio: "法国作曲家、管风琴家，作品旋律优美、配器透明。", workIDs: ["t4"], related: ["c_debussy"]),
        Composer(id: "c_mozart", name: "莫扎特", years: "1756–1791", country: "奥地利", period: "古典主义", bio: "古典主义时期代表作曲家，作品覆盖歌剧、交响曲、协奏曲与室内乐。", workIDs: ["t5"], related: ["c_beth"]),
        Composer(id: "c_a", name: "华彦钧（阿炳）", years: "1893–1950", country: "中国大陆", period: "近现代整理", bio: "民间音乐家，二胡、琵琶技艺精湛，留下《二泉映月》等传世曲目。", workIDs: ["t6", "t24"], related: ["c_folk"]),
        Composer(id: "c_folk", name: "民间传统乐曲", years: "历代流传", country: "中国大陆", period: "传统 / 融合", bio: "经历代艺人传唱、整理与改编的传统曲目，作者多已不可考。", workIDs: ["t7", "t8", "t9", "t11", "t12", "t22", "t23"], related: ["c_a"]),
        Composer(id: "c_he", name: "何占豪、陈钢", years: "1959 年首演", country: "中国大陆", period: "近现代创作民乐", bio: "《梁祝》小提琴协奏曲的创作者，以民族旋律结合西方协奏曲形式。", workIDs: ["t10"], related: ["c_folk"]),
        Composer(id: "c_chopin", name: "肖邦", years: "1810–1849", country: "波兰", period: "浪漫主义", bio: "钢琴诗人，作品以夜曲、练习曲、玛祖卡与波兰舞曲著称。", workIDs: ["t13"], related: ["c_schubert"]),
        Composer(id: "c_tchaikovsky", name: "柴可夫斯基", years: "1840–1893", country: "俄罗斯", period: "浪漫主义", bio: "俄罗斯浪漫主义作曲家，芭蕾舞剧、交响曲与协奏曲旋律鲜明。", workIDs: ["t14"], related: ["c_dvorak"]),
        Composer(id: "c_debussy", name: "德彪西", years: "1862–1918", country: "法国", period: "印象派", bio: "印象派音乐代表，以和声色彩与音色氛围著称。", workIDs: ["t15"], related: ["c_saint"]),
        Composer(id: "c_vivaldi", name: "维瓦尔第", years: "1678–1741", country: "意大利", period: "巴洛克", bio: "巴洛克小提琴协奏曲代表作曲家，《四季》广为流传。", workIDs: ["t16"], related: ["c_bach"]),
        Composer(id: "c_schubert", name: "舒伯特", years: "1797–1828", country: "奥地利", period: "浪漫主义", bio: "艺术歌曲之王，歌曲与钢琴小品兼具抒情与浪漫气质。", workIDs: ["t17", "t21"], related: ["c_chopin"]),
        Composer(id: "c_brahms", name: "勃拉姆斯", years: "1833–1897", country: "德国", period: "浪漫主义", bio: "古典与浪漫兼融的作曲家，交响曲、室内乐与舞曲结构严谨。", workIDs: ["t18"], related: ["c_beth"]),
        Composer(id: "c_grieg", name: "格里格", years: "1843–1907", country: "挪威", period: "浪漫主义", bio: "挪威民族乐派代表，戏剧配乐与钢琴抒情曲富有北欧色彩。", workIDs: ["t19"], related: ["c_debussy"]),
        Composer(id: "c_dvorak", name: "德沃夏克", years: "1841–1904", country: "捷克", period: "浪漫主义", bio: "波西米亚民族乐派代表，交响曲与室内乐融合乡土旋律。", workIDs: ["t20"], related: ["c_tchaikovsky"])
    ]

    // MARK: - 乐器

    let instruments: [Instrument] = [
        Instrument(id: "i_piano", name: "钢琴", family: "键盘乐器", timbre: "音域宽广，可同时承担旋律与和声，表现力丰富。", workIDs: ["t1", "t2", "t11", "t13", "t15", "t21"], related: ["i_violin"]),
        Instrument(id: "i_violin", name: "小提琴", family: "弓弦乐器", timbre: "音色接近人声，歌唱性强，是独奏与乐队的核心乐器。", workIDs: ["t5", "t10", "t16"], related: ["i_cello"]),
        Instrument(id: "i_cello", name: "大提琴", family: "弓弦乐器", timbre: "音色醇厚低沉，长音歌唱性突出。", workIDs: ["t3", "t4"], related: ["i_violin"]),
        Instrument(id: "i_erhu", name: "二胡", family: "中国拉弦乐器", timbre: "两根弦，音色接近人声，擅长抒情与叙事。", workIDs: ["t6", "t24"], related: ["i_guqin"]),
        Instrument(id: "i_guqin", name: "古琴", family: "中国弹拨乐器", timbre: "七弦，音色古朴，有散音、按音、泛音三种音色。", workIDs: ["t7"], related: ["i_pipa"]),
        Instrument(id: "i_pipa", name: "琵琶", family: "中国弹拨乐器", timbre: "四弦，技法丰富，文武曲皆善，可模拟锣鼓与叙事。", workIDs: ["t8"], related: ["i_guzheng"]),
        Instrument(id: "i_guzheng", name: "古筝", family: "中国弹拨乐器", timbre: "二十一弦，音色清亮华丽，擅长流水般的刮奏。", workIDs: ["t12", "t22"], related: ["i_pipa"]),
        Instrument(id: "i_flute", name: "笛子", family: "中国吹管乐器", timbre: "竹制横吹，音色明亮清脆，常演奏民歌旋律。", workIDs: ["t9"], related: ["i_guzheng"]),
        Instrument(id: "i_orchestra", name: "管弦乐队", family: "合奏", timbre: "多声部组合，可呈现丰富层次与宏大音响。", workIDs: ["t3", "t14", "t16", "t18", "t19", "t20"], related: ["i_strings"]),
        Instrument(id: "i_strings", name: "弦乐", family: "弓弦乐器", timbre: "弦乐组齐奏与和声铺陈，是乐队抒情的基础。", workIDs: ["t5", "t12", "t24"], related: ["i_orchestra"]),
        Instrument(id: "i_harp", name: "竖琴", family: "拨弦乐器", timbre: "音色晶莹流动，常作琶音与伴奏。", workIDs: [], related: ["i_piano"]),
        Instrument(id: "i_guitar", name: "古典吉他", family: "弹拨乐器", timbre: "音色温润，指弹与和弦兼备。", workIDs: [], related: ["i_piano"])
    ]

    // MARK: - 歌单

    let playlists: [Playlist] = [
        Playlist(id: "p1", name: "入门聆听三十首", desc: "适合初听古典与民乐的入门曲目", cover: "c1", workIDs: ["t1", "t2", "t3", "t4", "t5", "t9"], builtIn: true),
        Playlist(id: "p2", name: "睡前放松", desc: "宁静、舒缓的助眠与放松曲目", cover: "c3", workIDs: ["t1", "t15", "t17", "t22"], builtIn: true),
        Playlist(id: "p3", name: "情绪与意境", desc: "按情绪与场景挑选的聆听组合", cover: "c5", workIDs: ["t4", "t19", "t23"], builtIn: true),
        Playlist(id: "p4", name: "认识作曲家", desc: "按作曲家整理的代表性作品", cover: "c6", workIDs: ["t1", "t2", "t13", "t17"], builtIn: true),
        Playlist(id: "p5", name: "中西乐器对话", desc: "民族乐器与西洋乐器的融合之作", cover: "c4", workIDs: ["t10", "t11", "t12"], builtIn: true),
        Playlist(id: "p6", name: "中国民乐精华", desc: "独奏、合奏与民歌改编", cover: "c2", workIDs: ["t6", "t7", "t8", "t22", "t23"], builtIn: true)
    ]

    // MARK: - 学习章节

    let learning: [LearningChapter] = [
        LearningChapter(id: "l1", title: "怎么开始听一首曲子", desc: "先听旋律，再听结构与情绪", state: "done"),
        LearningChapter(id: "l2", title: "认识常见西洋乐器", desc: "弓弦、键盘与乐队编制", state: "done"),
        LearningChapter(id: "l3", title: "认识常见中国民族乐器", desc: "拉弦、弹拨与吹管", state: "doing"),
        LearningChapter(id: "l4", title: "认识交响曲、协奏曲、奏鸣曲等体裁", desc: "不同音乐形式与结构", state: "todo"),
        LearningChapter(id: "l5", title: "按历史时期聆听西方音乐", desc: "巴洛克到浪漫主义", state: "todo"),
        LearningChapter(id: "l6", title: "听懂中国民歌与器乐", desc: "五声音阶、曲式与流派", state: "todo"),
        LearningChapter(id: "l7", title: "进行中西音乐对比聆听", desc: "从旋律、乐器到结构", state: "todo"),
        LearningChapter(id: "l8", title: "做自己的聆听笔记", desc: "记录听到的主题与感受", state: "todo")
    ]

    // MARK: - 查询

    func track(id: String?) -> Track? {
        guard let id else { return nil }
        if let f = tracks.first(where: { $0.uid == id }) { return f }
        return tracks.first { $0.uid == "cat:\(id)" }
    }

    func composer(id: String?) -> Composer? {
        guard let id else { return nil }
        return composers.first { $0.id == id }
    }

    func instrument(id: String?) -> Instrument? {
        guard let id else { return nil }
        return instruments.first { $0.id == id }
    }

    func byZone(_ zone: String) -> [Track] {
        tracks.filter { $0.zone == zone }
    }

    func byComposer(_ id: String) -> [Track] {
        tracks.filter { $0.composerId == id }
    }

    func byInstrument(_ id: String) -> [Track] {
        let inst = instrument(id: id)
        return tracks.filter { $0.instrument.contains(inst?.name ?? "") }
    }

    func related(_ ids: [String]) -> [Track] {
        ids.compactMap { track(id: $0) }
    }
}
