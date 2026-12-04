import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @EnvironmentObject private var library: MusicLibrary
    @State private var showingImporter = false

    var body: some View {
        ZStack {
            Color.seeleBackground.ignoresSafeArea()
            VStack(spacing: 0) {
                header
                searchField
                tabBar
                if library.filteredTracks.isEmpty {
                    emptyState
                } else {
                    trackList
                }
                Spacer(minLength: 0)
                if library.player.currentTrack != nil {
                    MiniPlayer()
                        .padding(.horizontal, 18)
                        .padding(.bottom, 10)
                }
                bottomBar
            }
        }
        .fileImporter(isPresented: $showingImporter,
                      allowedContentTypes: [.audio, .mp3, .mpeg4Audio, .wav],
                      allowsMultipleSelection: true) { result in
            if case .success(let urls) = result { library.importFiles(urls) }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("SEELE").font(.system(size: 13, weight: .black, design: .rounded))
                    .tracking(5).foregroundStyle(Color.seeleAccent)
                Text(library.selectedTab == "Favorites" ? "Favorites" : "Your music")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
            }
            Spacer()
            Button { showingImporter = true } label: {
                Image(systemName: "plus").font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.black).frame(width: 46, height: 46)
                    .background(Color.seeleAccent, in: Circle())
            }
            .accessibilityLabel("Import music")
        }
        .padding(.horizontal, 22).padding(.top, 22).padding(.bottom, 18)
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").foregroundStyle(.white.opacity(0.45))
            TextField("Search tracks or artists", text: $library.searchText)
                .font(.system(size: 15))
                .tint(Color.seeleAccent)
        }
        .padding(15)
        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 15))
        .padding(.horizontal, 20).padding(.bottom, 20)
    }

    private var tabBar: some View {
        HStack(spacing: 10) {
            tab("Library", icon: "music.note.list")
            tab("Favorites", icon: "heart")
            Spacer()
            Text("\(library.filteredTracks.count) TRACKS")
                .font(.system(size: 10, weight: .bold, design: .rounded))
                .tracking(1.5).foregroundStyle(.white.opacity(0.35))
        }
        .padding(.horizontal, 22).padding(.bottom, 12)
    }

    private func tab(_ name: String, icon: String) -> some View {
        Button { library.selectedTab = name } label: {
            Label(name, systemImage: icon)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(library.selectedTab == name ? Color.seeleAccent : .white.opacity(0.48))
                .padding(.vertical, 9).padding(.horizontal, 12)
                .background(library.selectedTab == name ? Color.seeleAccent.opacity(0.12) : .clear,
                            in: Capsule())
        }
    }

    private var trackList: some View {
        ScrollView {
            LazyVStack(spacing: 4) {
                ForEach(library.filteredTracks) { track in
                    TrackRow(track: track)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 14) {
            Image(systemName: library.selectedTab == "Favorites" ? "heart" : "waveform")
                .font(.system(size: 42, weight: .light)).foregroundStyle(Color.seeleAccent.opacity(0.8))
            Text(library.selectedTab == "Favorites" ? "No favorites yet" : "Your library is waiting")
                .font(.system(size: 19, weight: .semibold))
            Text(library.selectedTab == "Favorites" ? "Save tracks you want to hear again." : "Import audio files to start listening.")
                .font(.system(size: 13)).foregroundStyle(.white.opacity(0.45))
            if library.selectedTab == "Library" {
                Button("Import audio") { showingImporter = true }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.black).padding(.horizontal, 18).padding(.vertical, 11)
                    .background(Color.seeleAccent, in: Capsule()).padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .multilineTextAlignment(.center).padding(30)
    }

    private var bottomBar: some View {
        HStack {
            Label("Listen", systemImage: "headphones")
            Spacer()
            Text("LOCAL LIBRARY").tracking(2)
            Spacer()
            Image(systemName: "slider.horizontal.3")
        }
        .font(.system(size: 11, weight: .semibold))
        .foregroundStyle(.white.opacity(0.4))
        .padding(.horizontal, 26).padding(.vertical, 17)
        .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.07)).frame(height: 1) }
    }
}
