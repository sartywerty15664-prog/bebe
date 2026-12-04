import XCTest
@testable import SeeleStudio

final class TrackTests: XCTestCase {
    func testTrackUsesProvidedMetadata() {
        let url = URL(fileURLWithPath: "/tmp/demo.m4a")
        let track = Track(title: "Demo", artist: "Artist", fileURL: url, duration: 125)
        XCTAssertEqual(track.title, "Demo")
        XCTAssertEqual(track.artist, "Artist")
        XCTAssertEqual(track.duration, 125)
        XCTAssertFalse(track.isFavorite)
    }
}
