import Foundation

@MainActor
final class Store: ObservableObject {
    @Published var tracks: [Track] = []
    @Published var composers: [Composer] = []
    @Published var instruments: [Instrument] = []
    @Published var playlists: [Playlist] = []
    @Published var favorites = Set<String>()
    @Published var history: [String] = []
    @Published var currentTrack: Track?
    @Published var isPlaying = false
    @Published var queue: [Track] = []

    // 模拟器用 127.0.0.1；真机需改为局域网 IP（如 http://192.168.x.x:8000）
    let baseURL = "http://127.0.0.1:8000"

    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        return d
    }()

    func fetch<T: Codable>(_ path: String) async throws -> T {
        guard let url = URL(string: baseURL + path) else { throw URLError(.badURL) }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else { throw URLError(.badServerResponse) }
        return try decoder.decode(T.self, from: data)
    }

    func loadAll() async {
        async let t: [Track] = (try? fetch("/api/tracks")) ?? []
        async let c: [Composer] = (try? fetch("/api/composers")) ?? []
        async let i: [Instrument] = (try? fetch("/api/instruments")) ?? []
        async let p: [Playlist] = (try? fetch("/api/playlists")) ?? []
        tracks = await t
        composers = await c
        instruments = await i
        playlists = await p
    }

    func track(id: String?) -> Track? {
        guard let id else { return nil }
        return tracks.first { $0.id == id }
    }

    func composer(id: String?) -> Composer? {
        guard let id else { return nil }
        return composers.first { $0.id == id }
    }

    func instrument(id: String?) -> Instrument? {
        guard let id else { return nil }
        return instruments.first { $0.id == id }
    }

    func toggleFav(_ id: String) {
        if favorites.contains(id) { favorites.remove(id) } else { favorites.insert(id) }
    }

    func play(_ track: Track, queue: [Track]) {
        currentTrack = track
        self.queue = queue
        isPlaying = true
        if !history.contains(track.id) { history.insert(track.id, at: 0) }
    }

    func togglePlay() { isPlaying.toggle() }

    func zoneTracks(_ zone: String) -> [Track] {
        tracks.filter { $0.zone == zone }
    }
}
