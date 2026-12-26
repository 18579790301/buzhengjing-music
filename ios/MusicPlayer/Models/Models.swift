import Foundation

struct Segment: Codable, Identifiable {
    let id = UUID()
    let t: Int?
    let label: String?

    enum CodingKeys: String, CodingKey { case t, label }
}

struct Track: Codable, Identifiable {
    let id: String
    let titleCn: String
    let titleOriginal: String?
    let composerId: String?
    let composerName: String?
    let country: String?
    let period: String?
    let genre: String?
    let instrument: [String]?
    let performanceForm: String?
    let key: String?
    let durationSeconds: Int?
    let mood: [String]?
    let scene: [String]?
    let difficulty: String?
    let zone: String?
    let fusionType: String?
    let cover: String?
    let summary: String?
    let background: String?
    let listeningPoints: [String]?
    let famousSegments: [Segment]?
    let related: [String]?
    let audioUrl: String?
    let status: String?

    var instrumentText: String { (instrument ?? []).joined(separator: "、") }
    var moodText: String { (mood ?? []).joined(separator: "、") }
}

struct Composer: Codable, Identifiable {
    let id: String
    let name: String
    let birthYear: String?
    let deathYear: String?
    let country: String?
    let period: String?
    let bio: String?
    let status: String?
}

struct Instrument: Codable, Identifiable {
    let id: String
    let name: String
    let family: String?
    let timbre: String?
    let worksIntro: String?
    let related: [String]?
    let status: String?
}

struct Playlist: Codable, Identifiable {
    let id: String
    let name: String
    let desc: String?
    let cover: String?
    let tracks: [String]?
    let status: String?
}

struct KnowledgeArticle: Codable, Identifiable {
    let id: String
    let title: String
    let category: String?
    let body: String?
    let relatedTrackId: String?
    let status: String?
}
