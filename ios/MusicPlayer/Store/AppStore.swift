import Foundation
import Combine

@MainActor
final class AppStore: ObservableObject {
    static let shared = AppStore()

    @Published var favorites: Set<String> = []
    @Published var favComposers: Set<String> = []
    @Published var favInstruments: Set<String> = []
    @Published var recents: [Track] = []
    @Published var customPlaylists: [Playlist] = []
    @Published var cacheBytes: Int64 = 0
    @Published var toast: String? = nil

    private struct Snapshot: Codable {
        var favorites: Set<String> = []
        var favComposers: Set<String> = []
        var favInstruments: Set<String> = []
        var recents: [Track] = []
        var customPlaylists: [Playlist] = []
    }

    private var fileURL: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("library.json")
    }

    private init() {
        load()
        Task { await refreshCacheSize() }
    }

    // MARK: - 持久化

    private func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        guard let snap = try? JSONDecoder().decode(Snapshot.self, from: data) else { return }
        favorites = snap.favorites
        favComposers = snap.favComposers
        favInstruments = snap.favInstruments
        recents = snap.recents
        customPlaylists = snap.customPlaylists
    }

    func save() {
        let snap = Snapshot(favorites: favorites, favComposers: favComposers,
                            favInstruments: favInstruments, recents: recents,
                            customPlaylists: customPlaylists)
        if let data = try? JSONEncoder().encode(snap) {
            try? data.write(to: fileURL, options: .atomic)
        }
    }

    // MARK: - 收藏曲目

    func isFavorite(_ t: Track) -> Bool { favorites.contains(t.uid) }

    func toggleFavorite(_ t: Track) {
        if favorites.contains(t.uid) {
            favorites.remove(t.uid)
            toast = "已取消收藏"
        } else {
            favorites.insert(t.uid)
            toast = "已收藏"
        }
        save()
    }

    // MARK: - 收藏作曲家 / 乐器

    func isFavComposer(_ id: String) -> Bool { favComposers.contains(id) }
    func toggleComposer(_ id: String) {
        if favComposers.contains(id) { favComposers.remove(id) } else { favComposers.insert(id) }
        save()
    }

    func isFavInstrument(_ id: String) -> Bool { favInstruments.contains(id) }
    func toggleInstrument(_ id: String) {
        if favInstruments.contains(id) { favInstruments.remove(id) } else { favInstruments.insert(id) }
        save()
    }

    // MARK: - 最近在听

    func notePlayed(_ t: Track) {
        recents.removeAll { $0.uid == t.uid }
        recents.insert(t, at: 0)
        if recents.count > 60 { recents = Array(recents.prefix(60)) }
        save()
    }

    // MARK: - 自建歌单

    func createPlaylist(name: String) {
        let n = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !n.isEmpty else { return }
        customPlaylists.append(Playlist(id: UUID().uuidString, name: n, builtIn: false))
        save()
        toast = "已创建「\(n)」"
    }

    func deletePlaylist(_ id: String) {
        customPlaylists.removeAll { $0.id == id }
        save()
        toast = "歌单已删除"
    }

    func add(_ track: Track, to playlistID: String) {
        guard let i = customPlaylists.firstIndex(where: { $0.id == playlistID }) else { return }
        if customPlaylists[i].workIDs.contains(track.uid) {
            toast = "这首已经在歌单里了"
            return
        }
        customPlaylists[i].workIDs.append(track.uid)
        save()
        toast = "已加入歌单"
    }

    func remove(_ track: Track, from playlistID: String) {
        guard let i = customPlaylists.firstIndex(where: { $0.id == playlistID }) else { return }
        customPlaylists[i].workIDs.removeAll { $0 == track.uid }
        save()
        toast = "已从歌单移除"
    }

    // MARK: - 缓存

    func refreshCacheSize() async {
        cacheBytes = await AudioCache.shared.totalSize()
    }

    func clearCache() async {
        do {
            try await AudioCache.shared.clear()
            await refreshCacheSize()
            toast = "缓存已清理，歌单和收藏都还在"
        } catch {
            toast = "清理失败，请稍后重试"
        }
    }
}
