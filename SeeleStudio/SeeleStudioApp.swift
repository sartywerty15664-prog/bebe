import SwiftUI

@main
struct SeeleStudioApp: App {
    @StateObject private var library = MusicLibrary()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(library)
                .preferredColorScheme(.dark)
        }
    }
}
