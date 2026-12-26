import Foundation

// MARK: - 音源

enum Source: String, Codable, CaseIterable, Identifiable {
    case kuwo, netease, kugou, bili, audius

    var id: String { rawValue }

    var label: String {
        switch self {
        case .kuwo: return "酷我"
        case .netease: return "网易云"
        case .kugou: return "酷狗"
        case .bili: return "B 站"
        case .audius: return "Audius"
        }
    }
}

// MARK: - 分区

enum Zone: String, Codable, CaseIterable, Identifiable {
    case classical, folk, fusion

    var id: String { rawValue }

    var name: String {
        switch self {
        case .classical: return "西方古典"
        case .folk: return "中国民乐"
        case .fusion: return "中西融合"
        }
    }

    var subtitle: String {
        switch self {
        case .classical: return "巴洛克 · 古典 · 浪漫 · 印象"
        case .folk: return "独奏 · 合奏 · 民歌与器乐"
        case .fusion: return "中西乐器与曲式的结合"
        }
    }
}

// MARK: - 曲目分段提示

struct Segment: Codable, Hashable, Identifiable {
    var id: String { "\(t)-\(label)" }
    var t: Int
    var label: String
}

// MARK: - 曲目（在线播放字段 + 听学元数据合一）

struct Track: Identifiable, Codable, Hashable {
    // 播放 / 检索
    var uid: String
    var title: String
    var artist: String
    var album: String
    var duration: Double
    var source: Source
    var rawID: String
    var cover: String?

    // 听学元数据（内置清单填写；在线搜索结果可为空）
    var original: String?
    var composerId: String?
    var composer: String?
    var country: String?
    var period: String?
    var genre: String?
    var instrument: [String]
    var mood: [String]
    var scene: [String]
    var difficulty: String?
    var key: String?
    var zone: String?
    var summary: String?
    var background: String?
    var listening: [String]
    var segments: [Segment]
    var related: [String]

    var id: String { uid }

    init(uid: String, title: String, artist: String, album: String = "",
         duration: Double, source: Source, rawID: String, cover: String? = nil,
         original: String? = nil, composerId: String? = nil, composer: String? = nil,
         country: String? = nil, period: String? = nil, genre: String? = nil,
         instrument: [String] = [], mood: [String] = [], scene: [String] = [],
         difficulty: String? = nil, key: String? = nil, zone: String? = nil,
         summary: String? = nil, background: String? = nil,
         listening: [String] = [], segments: [Segment] = [], related: [String] = []) {
        self.uid = uid
        self.title = title
        self.artist = artist
        self.album = album
        self.duration = duration
        self.source = source
        self.rawID = rawID
        self.cover = cover
        self.original = original
        self.composerId = composerId
        self.composer = composer
        self.country = country
        self.period = period
        self.genre = genre
        self.instrument = instrument
        self.mood = mood
        self.scene = scene
        self.difficulty = difficulty
        self.key = key
        self.zone = zone
        self.summary = summary
        self.background = background
        self.listening = listening
        self.segments = segments
        self.related = related
    }

    var seed: String { title + (composer ?? artist) }

    var zoneName: String {
        Zone(rawValue: zone ?? "")?.name ?? "全部"
    }

    var instrumentText: String { instrument.joined(separator: "、") }
    var moodText: String { mood.joined(separator: "、") }
}

// MARK: - 作曲家

struct Composer: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var years: String
    var country: String
    var period: String
    var bio: String
    var workIDs: [String]
    var related: [String]

    var workCount: Int { workIDs.count }
}

// MARK: - 乐器

struct Instrument: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var family: String
    var timbre: String
    var workIDs: [String]
    var related: [String]
}

// MARK: - 歌单

struct Playlist: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var desc: String
    var cover: String?
    var workIDs: [String]
    var builtIn: Bool

    init(id: String, name: String, desc: String = "", cover: String? = nil,
         workIDs: [String] = [], builtIn: Bool = false) {
        self.id = id
        self.name = name
        self.desc = desc
        self.cover = cover
        self.workIDs = workIDs
        self.builtIn = builtIn
    }
}

// MARK: - 学习章节

struct LearningChapter: Identifiable, Codable, Hashable {
    var id: String
    var title: String
    var desc: String
    var state: String // done / doing / todo
    var guide: String?
    var points: [String]
    var workIDs: [String]

    init(id: String, title: String, desc: String, state: String,
         guide: String? = nil, points: [String] = [], workIDs: [String] = []) {
        self.id = id
        self.title = title
        self.desc = desc
        self.state = state
        self.guide = guide
        self.points = points
        self.workIDs = workIDs
    }
}

// MARK: - 播放模式

enum PlayMode: String, Codable {
    case order, loop, single

    var label: String {
        switch self {
        case .order: return "顺序播放"
        case .loop: return "列表循环"
        case .single: return "单曲循环"
        }
    }
}
