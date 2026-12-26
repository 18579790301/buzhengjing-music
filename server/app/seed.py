import json
from .db import db_session, init_db

COMPOSERS = [
    {"id": "c_beth", "name": "贝多芬", "birth_year": "1770", "death_year": "1827", "country": "德国", "period": "古典主义 · 早期浪漫", "bio": "集古典主义之大成、开浪漫主义之先河的作曲家，创作跨越晚期古典与早期浪漫时期。", "status": "可上线"},
    {"id": "c_bach", "name": "巴赫", "birth_year": "1685", "death_year": "1750", "country": "德国", "period": "巴洛克", "bio": "巴洛克音乐的集大成者，作品以复调与和声的严谨著称。", "status": "可上线"},
    {"id": "c_saint", "name": "圣桑", "birth_year": "1835", "death_year": "1921", "country": "法国", "period": "浪漫主义", "bio": "法国作曲家、管风琴家，作品旋律优雅、配器精巧。", "status": "可上线"},
    {"id": "c_mozart", "name": "莫扎特", "birth_year": "1756", "death_year": "1791", "country": "奥地利", "period": "古典主义", "bio": "古典主义时期代表作曲家，作品覆盖歌剧、交响曲、协奏曲与室内乐。", "status": "可上线"},
    {"id": "c_a", "name": "华彦钧（阿炳）", "birth_year": "1893", "death_year": "1950", "country": "中国大陆", "period": "近现代", "bio": "民间音乐家，擅长二胡与琵琶，留下《二泉映月》等传世曲目。", "status": "可上线"},
    {"id": "c_folk", "name": "民间传统乐曲", "birth_year": None, "death_year": None, "country": "中国大陆", "period": "传统 / 民间流传", "bio": "传统曲目作者多不可考，此处记录整理者、改编者与演奏者信息。", "status": "可上线"},
    {"id": "c_he", "name": "何占豪、陈钢", "birth_year": "1933– / 1935–", "death_year": None, "country": "中国大陆", "period": "近现代创作民乐", "bio": "《梁祝》小提琴协奏曲的合作者，探索民族题材与西方曲式的结合。", "status": "可上线"},
]

INSTRUMENTS = [
    {"id": "i_piano", "name": "钢琴", "family": "键盘乐器", "timbre": "音域宽广，可同时承担旋律与和声，表现力丰富。", "works_intro": "奏鸣曲、钢琴小品、协奏曲与改编曲。", "related": ["i_violin"]},
    {"id": "i_violin", "name": "小提琴", "family": "弓弦乐器", "timbre": "音色接近人声，歌唱性强，是独奏与乐队的核心乐器。", "works_intro": "奏鸣曲、协奏曲、室内乐与管弦乐作品。", "related": ["i_cello"]},
    {"id": "i_cello", "name": "大提琴", "family": "弓弦乐器", "timbre": "音色醇厚低沉，长音歌唱性突出。", "works_intro": "独奏奏鸣曲、协奏曲与室内乐。", "related": ["i_violin"]},
    {"id": "i_erhu", "name": "二胡", "family": "中国拉弦乐器", "timbre": "两根弦，音色接近人声，擅长抒情与叙事。", "works_intro": "独奏曲与民间器乐合奏。", "related": ["i_guqin"]},
    {"id": "i_guqin", "name": "古琴", "family": "中国弹拨乐器", "timbre": "七弦，音色古朴，有散音、按音、泛音三种音色。", "works_intro": "传统文人独奏名曲。", "related": ["i_pipa"]},
    {"id": "i_pipa", "name": "琵琶", "family": "中国弹拨乐器", "timbre": "四弦，技法丰富，文武曲皆善，可模拟锣鼓与叙事。", "works_intro": "大套武曲与文曲独奏。", "related": ["i_guzheng"]},
    {"id": "i_guzheng", "name": "古筝", "family": "中国弹拨乐器", "timbre": "二十一弦，音色清亮华丽，擅长流水般的刮奏。", "works_intro": "独奏曲与中西融合改编。", "related": ["i_pipa"]},
    {"id": "i_flute", "name": "笛子", "family": "中国吹管乐器", "timbre": "竹制横吹，音色明亮清脆，常演奏民歌旋律。", "works_intro": "民歌改编曲与合奏。", "related": ["i_guzheng"]},
]

TRACKS = [
    {"id": "t1", "title_cn": "月光奏鸣曲 · 第一乐章", "title_original": "Sonata No.14 \"Mondschein\"", "composer_id": "c_beth", "country": "德国", "period": "古典主义", "genre": "奏鸣曲", "instrument": ["钢琴"], "performance_form": "独奏", "key": "升 C 小调", "duration_seconds": 200, "mood": ["忧郁", "宁静"], "scene": ["睡前放松", "阅读"], "difficulty": "入门级", "zone": "classical", "cover": "c1", "summary": "贝多芬最广为人知的钢琴奏鸣曲之一，第一乐章以缓慢摇曳的分解和弦与沉思般的旋律著称。", "background": "作于 1801 年，题献给朱丽叶塔·圭恰迪尔；\"月光\"之名来自后人对第一乐章氛围的形容。", "listening_points": ["聆听左手持续摇曳的分解和弦", "注意旋律线条如何在和声上漂浮", "感受乐章由宁静到情绪起伏的变化"], "famous_segments": [{"t": 0, "label": "主题首次出现"}, {"t": 48, "label": "情绪略微上扬"}, {"t": 120, "label": "再现主题"}], "related": ["t2", "t3"], "instrumentId": "i_piano"},
    {"id": "t2", "title_cn": "致爱丽丝", "title_original": "Für Elise", "composer_id": "c_beth", "country": "德国", "period": "古典主义", "genre": "钢琴小品", "instrument": ["钢琴"], "performance_form": "独奏", "key": "A 小调", "duration_seconds": 180, "mood": ["温柔", "明亮"], "scene": ["下午茶", "入门听赏"], "difficulty": "入门级", "zone": "classical", "cover": "c2", "summary": "一首轻快灵动的钢琴小品，回旋曲式结构，旋律朴素亲切。", "background": "创作于 1810 年，题献对象\"爱丽丝\"的身份后世众说纷纭。", "listening_points": ["辨识回旋曲主题的反复出现", "注意左右手音色的对话", "体会轻快节奏与抒情段落的对比"], "famous_segments": [{"t": 0, "label": "主题进入"}, {"t": 60, "label": "对比中段"}, {"t": 120, "label": "主题再现"}], "related": ["t1"], "instrumentId": "i_piano"},
    {"id": "t3", "title_cn": "G 弦上的咏叹调", "title_original": "Air on the G String", "composer_id": "c_bach", "country": "德国", "period": "巴洛克", "genre": "管弦乐作品", "instrument": ["管弦乐队"], "performance_form": "乐队合奏", "key": "D 大调", "duration_seconds": 250, "mood": ["宁静", "庄严"], "scene": ["冥想", "艺术欣赏"], "difficulty": "入门级", "zone": "classical", "cover": "c3", "summary": "取自巴赫第三管弦乐组曲，后被改编为仅用 G 弦演奏的著名咏叹调。", "background": "原为乐队作品，19 世纪末经奥古斯特·威廉密改编为大提琴与钢琴版本。", "listening_points": ["听绵长舒展的旋律线条", "感受和声的平稳推进", "注意声部之间的衬托关系"], "famous_segments": [{"t": 0, "label": "咏叹主题"}, {"t": 90, "label": "情绪延伸"}, {"t": 180, "label": "主题再现"}], "related": ["t4"], "instrumentId": "i_cello"},
    {"id": "t4", "title_cn": "天鹅", "title_original": "Le Cygne", "composer_id": "c_saint", "country": "法国", "period": "浪漫主义", "genre": "室内乐", "instrument": ["大提琴", "钢琴"], "performance_form": "二重奏", "key": "C 大调", "duration_seconds": 250, "mood": ["宁静", "悠远"], "scene": ["冥想", "睡前放松"], "difficulty": "入门级", "zone": "classical", "cover": "c4", "summary": "《动物狂欢节》中最著名的一曲，大提琴如歌的旋律如天鹅浮游水面。", "background": "作于 1886 年，是圣桑生前唯一允许公开演出的狂欢节选段。", "listening_points": ["听大提琴歌唱般的连奏", "钢琴伴奏如水波荡漾", "体会旋律的起伏与呼吸"], "famous_segments": [{"t": 0, "label": "主题呈现"}, {"t": 100, "label": "中段展开"}, {"t": 190, "label": "结尾渐弱"}], "related": ["t3"], "instrumentId": "i_cello"},
    {"id": "t5", "title_cn": "小夜曲 · 第一乐章", "title_original": "Eine kleine Nachtmusik K.527", "composer_id": "c_mozart", "country": "奥地利", "period": "古典主义", "genre": "小夜曲", "instrument": ["弦乐"], "performance_form": "室内乐", "key": "G 大调", "duration_seconds": 330, "mood": ["欢乐", "明亮"], "scene": ["用餐", "下午茶"], "difficulty": "入门级", "zone": "classical", "cover": "c6", "summary": "莫扎特最具代表性的弦乐小夜曲，结构轻盈明快。", "background": "完成于 1787 年，是古典主义娱乐性管弦乐的典范。", "listening_points": ["辨识弦乐齐奏的主题", "注意旋律与伴奏的分工", "感受古典时期的均衡与优雅"], "famous_segments": [{"t": 0, "label": "主题齐奏"}, {"t": 80, "label": "第二主题"}, {"t": 200, "label": "主题再现"}], "related": ["t1"], "instrumentId": "i_violin"},
    {"id": "t6", "title_cn": "二泉映月", "title_original": "传统二胡曲", "composer_id": "c_a", "country": "中国大陆", "period": "近现代整理", "genre": "独奏曲", "instrument": ["二胡"], "performance_form": "独奏", "key": "羽调式", "duration_seconds": 360, "mood": ["忧郁", "悠远"], "scene": ["阅读", "艺术欣赏"], "difficulty": "进阶级", "zone": "folk", "cover": "c5", "summary": "华彦钧创作并演奏的二胡名曲，旋律如泣如诉，意境深远。", "background": "记录于 1950 年的录音，是近现代中国二胡音乐的代表曲目。", "listening_points": ["听二胡音色的虚实变化", "体会旋律的叹息与起伏", "留意滑音与揉弦的表达"], "famous_segments": [{"t": 0, "label": "主题呈示"}, {"t": 90, "label": "情绪展开"}, {"t": 220, "label": "高潮再现"}], "related": ["t8"], "instrumentId": "i_erhu"},
    {"id": "t7", "title_cn": "高山流水", "title_original": "古琴曲", "composer_id": "c_folk", "country": "中国大陆", "period": "传统文人音乐", "genre": "独奏曲", "instrument": ["古琴"], "performance_form": "独奏", "key": "宫调式", "duration_seconds": 300, "mood": ["质朴", "悠远"], "scene": ["冥想", "阅读"], "difficulty": "深度赏析级", "zone": "folk", "cover": "c3", "summary": "古琴经典名曲，源自\"知音\"典故，描写山高水长的意境。", "background": "曲谱流传于历代琴谱，不同流派打谱版本各异。", "listening_points": ["区分散音、按音与泛音", "听段落对山水意境的描写", "体会留白与余韵"], "famous_segments": [{"t": 0, "label": "山之巍峨"}, {"t": 120, "label": "水之奔流"}, {"t": 220, "label": "余韵收束"}], "related": ["t6"], "instrumentId": "i_guqin"},
    {"id": "t8", "title_cn": "十面埋伏", "title_original": "琵琶武曲", "composer_id": "c_folk", "country": "中国大陆", "period": "传统器乐", "genre": "独奏曲", "instrument": ["琵琶"], "performance_form": "独奏", "key": "——", "duration_seconds": 270, "mood": ["激昂", "庄严"], "scene": ["艺术欣赏"], "difficulty": "深度赏析级", "zone": "folk", "cover": "c5", "summary": "著名琵琶武曲，以叙事手法描写楚汉相争的战场场面。", "background": "清代琵琶谱已有记载，是传统琵琶大套武曲的代表。", "listening_points": ["辨识琵琶模拟的鼓声与马蹄", "注意扫弦、轮指等技法", "听叙事段落的起承转合"], "famous_segments": [{"t": 0, "label": "列阵"}, {"t": 90, "label": "激战"}, {"t": 190, "label": "尾声"}], "related": ["t7"], "instrumentId": "i_pipa"},
    {"id": "t9", "title_cn": "茉莉花", "title_original": "江苏民歌", "composer_id": "c_folk", "country": "中国大陆", "period": "民间音乐", "genre": "民歌改编曲", "instrument": ["笛子", "民乐合奏"], "performance_form": "合奏", "key": "——", "duration_seconds": 200, "mood": ["温柔", "质朴"], "scene": ["下午茶", "入门听赏"], "difficulty": "入门级", "zone": "folk", "cover": "c2", "summary": "流传极广的江苏民歌，旋律婉转优美，是中国民歌的代表之一。", "background": "曲调在清代民间已流传，后被改编为多种器乐与合唱版本。", "listening_points": ["熟记婉转的主旋律", "感受五声音阶的色彩", "体会乐句的呼吸感"], "famous_segments": [{"t": 0, "label": "主题"}, {"t": 70, "label": "变奏"}, {"t": 140, "label": "再现"}], "related": ["t12"], "instrumentId": "i_flute"},
    {"id": "t10", "title_cn": "梁祝 · 小提琴协奏曲（节选）", "title_original": "Butterfly Lovers", "composer_id": "c_he", "country": "中国大陆", "period": "近现代创作民乐", "genre": "协奏曲", "instrument": ["小提琴", "管弦乐队"], "performance_form": "中西乐器合奏", "key": "——", "duration_seconds": 600, "mood": ["浪漫", "悲伤"], "scene": ["艺术欣赏"], "difficulty": "进阶级", "zone": "fusion", "cover": "c4", "summary": "以中国民间故事为题材，用西方协奏曲形式写成的中西融合代表作。", "background": "1959 年首演，将民族旋律与西方曲式、配器相结合。", "listening_points": ["听小提琴代表的人物主题", "感受中西乐器的对话", "辨识爱情、冲突与化蝶段落"], "famous_segments": [{"t": 0, "label": "主题呈示"}, {"t": 150, "label": "草台结拜"}, {"t": 300, "label": "抗婚冲突"}, {"t": 450, "label": "化蝶"}], "related": ["t11", "t9"], "instrumentId": "i_violin"},
    {"id": "t11", "title_cn": "钢琴版 · 茉莉花", "title_original": "民歌钢琴改编", "composer_id": "c_folk", "country": "中国大陆", "period": "中西融合", "genre": "民歌改编曲", "instrument": ["钢琴"], "performance_form": "独奏", "key": "——", "duration_seconds": 190, "mood": ["温柔", "宁静"], "scene": ["睡前放松", "阅读"], "difficulty": "入门级", "zone": "fusion", "cover": "c1", "summary": "西洋钢琴演奏中国民歌，是\"西方乐器演奏中国作品\"的融合类型。", "background": "由中国传统民歌旋律改编为钢琴独奏版本。", "listening_points": ["听钢琴对民歌旋律的歌唱", "注意伴奏织体的衬托", "体会中西音色的结合"], "famous_segments": [{"t": 0, "label": "主题"}, {"t": 70, "label": "变奏展开"}, {"t": 140, "label": "再现"}], "related": ["t9", "t12"], "instrumentId": "i_piano"},
    {"id": "t12", "title_cn": "渔舟唱晚（古筝与弦乐）", "title_original": "传统曲改编", "composer_id": "c_folk", "country": "中国大陆", "period": "中西融合", "genre": "合奏曲", "instrument": ["古筝", "弦乐"], "performance_form": "中西乐器合奏", "key": "——", "duration_seconds": 300, "mood": ["宁静", "悠远"], "scene": ["冥想", "阅读"], "difficulty": "进阶级", "zone": "fusion", "cover": "c3", "summary": "民族乐器与西洋弦乐合作的融合版本，描写夕阳下渔舟归来的景象。", "background": "传统古筝曲经重新配器，加入西洋弦乐声部衬托。", "listening_points": ["听古筝的主奏线条", "感受弦乐的背景铺陈", "体会两段式的意境变化"], "famous_segments": [{"t": 0, "label": "夕阳江面"}, {"t": 120, "label": "渔舟归晚"}, {"t": 220, "label": "余韵"}], "related": ["t7"], "instrumentId": "i_guzheng"},
]

PLAYLISTS = [
    {"id": "p1", "name": "零基础古典入门", "desc": "旋律辨识度高、结构简单的西方古典", "cover": "c1", "tracks": ["t1", "t2", "t3", "t4", "t5"]},
    {"id": "p2", "name": "中国民乐入门", "desc": "熟悉的传统名曲与民歌改编", "cover": "c2", "tracks": ["t6", "t7", "t8", "t9"]},
    {"id": "p3", "name": "睡前舒缓", "desc": "宁静悠远，适合睡前放松", "cover": "c3", "tracks": ["t1", "t3", "t4", "t9", "t11"]},
    {"id": "p4", "name": "学习专注", "desc": "柔和不抢注意力的背景音乐", "cover": "c6", "tracks": ["t2", "t5", "t12"]},
    {"id": "p5", "name": "中西乐器对话", "desc": "民族乐器与西洋乐器的融合之作", "cover": "c4", "tracks": ["t10", "t11", "t12"]},
    {"id": "p6", "name": "经典片段到完整作品", "desc": "从熟悉旋律过渡到完整聆听", "cover": "c5", "tracks": ["t4", "t6", "t10"]},
]


def _dump(v):
    return json.dumps(v, ensure_ascii=False) if v is not None else None


def seed_if_empty():
    init_db()
    with db_session() as conn:
        cnt = conn.execute("SELECT COUNT(*) c FROM tracks").fetchone()["c"]
        if cnt > 0:
            return
        for c in COMPOSERS:
            conn.execute("INSERT INTO composers(id,name,birth_year,death_year,country,period,bio,works_note,status) VALUES (?,?,?,?,?,?,?,?,?)",
                         (c["id"], c["name"], c["birth_year"], c["death_year"], c["country"], c["period"], c["bio"], None, c["status"]))
        for i in INSTRUMENTS:
            conn.execute("INSERT INTO instruments(id,name,family,timbre,works_intro,related,status) VALUES (?,?,?,?,?,?,?)",
                         (i["id"], i["name"], i["family"], i["timbre"], i["works_intro"], _dump(i["related"]), i.get("status", "可上线")))
        for t in TRACKS:
            conn.execute("""INSERT INTO tracks(id,title_cn,title_original,composer_id,country,period,genre,instrument,performance_form,key,duration_seconds,mood,scene,difficulty,zone,cover,summary,background,listening_points,famous_segments,related,audio_source,license_note,status)
                VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)""",
                (t["id"], t["title_cn"], t["title_original"], t["composer_id"], t["country"], t["period"], t["genre"],
                 _dump(t["instrument"]), t["performance_form"], t["key"], t["duration_seconds"], _dump(t["mood"]), _dump(t["scene"]),
                 t["difficulty"], t["zone"], t["cover"], t["summary"], t["background"], _dump(t["listening_points"]),
                 _dump(t["famous_segments"]), _dump(t["related"]), None, "原型占位，授权待核实，上线前补齐授权记录", "待版权审核"))
        for p in PLAYLISTS:
            conn.execute("INSERT INTO playlists(id,name,desc,cover,tracks,status) VALUES (?,?,?,?,?,?)",
                         (p["id"], p["name"], p["desc"], p["cover"], _dump(p["tracks"]), "可上线"))
