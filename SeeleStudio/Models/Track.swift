import Foundation

struct Track: Identifiable, Hashable {
    let id: UUID
    var title: String
    var artist: String
    var fileURL: URL
    var duration: TimeInterval
    var isFavorite: Bool

    init(id: UUID = UUID(), title: String, artist: String = "Unknown Artist",
         fileURL: URL, duration: TimeInterval = 0, isFavorite: Bool = false) {
        self.id = id
        self.title = title
        self.artist = artist
        self.fileURL = fileURL
        self.duration = duration
        self.isFavorite = isFavorite
    }
}
