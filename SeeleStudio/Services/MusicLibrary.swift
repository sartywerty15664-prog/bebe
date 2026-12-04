import Foundation
import Combine
import AVFoundation

@MainActor
final class MusicLibrary: ObservableObject {
    @Published var tracks: [Track] = []
    @Published var searchText = ""
    @Published var selectedTab = "Library"
    @Published var player = AudioPlayer()

    var filteredTracks: [Track] {
        let source = selectedTab == "Favorites" ? tracks.filter(\.isFavorite) : tracks
        guard !searchText.isEmpty else { return source }
        return source.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            $0.artist.localizedCaseInsensitiveContains(searchText)
        }
    }

    func importFiles(_ urls: [URL]) {
        for url in urls {
            let access = url.startAccessingSecurityScopedResource()
            defer { if access { url.stopAccessingSecurityScopedResource() } }
            let destination = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                .appendingPathComponent(url.lastPathComponent)
            do {
                if !FileManager.default.fileExists(atPath: destination.path) {
                    try FileManager.default.copyItem(at: url, to: destination)
                }
                let asset = AVURLAsset(url: destination)
                let title = destination.deletingPathExtension().lastPathComponent
                let track = Track(title: title, fileURL: destination)
                tracks.append(track)
                Task {
                    let seconds = (try? await asset.load(.duration).seconds) ?? 0
                    if let index = tracks.firstIndex(where: { $0.id == track.id }) {
                        tracks[index].duration = seconds.isFinite ? seconds : 0
                    }
                }
            } catch {
                print("Could not import \(url.lastPathComponent): \(error)")
            }
        }
    }

    func toggleFavorite(_ track: Track) {
        guard let index = tracks.firstIndex(where: { $0.id == track.id }) else { return }
        tracks[index].isFavorite.toggle()
    }
}
