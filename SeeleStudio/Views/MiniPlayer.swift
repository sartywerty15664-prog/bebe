import SwiftUI

struct MiniPlayer: View {
    @EnvironmentObject private var library: MusicLibrary

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 12) {
                RoundedRectangle(cornerRadius: 10).fill(Color.seeleAccent.opacity(0.16))
                    .overlay(Image(systemName: "waveform").foregroundStyle(Color.seeleAccent))
                    .frame(width: 42, height: 42)
                VStack(alignment: .leading, spacing: 3) {
                    Text(library.player.currentTrack?.title ?? "Nothing playing")
                        .font(.system(size: 13, weight: .semibold)).lineLimit(1)
                    Text(library.player.currentTrack?.artist ?? "")
                        .font(.system(size: 11)).foregroundStyle(.white.opacity(0.42))
                }
                Spacer()
                Button { library.player.togglePlayback() } label: {
                    Image(systemName: library.player.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 19, weight: .semibold)).foregroundStyle(Color.seeleAccent)
                        .frame(width: 42, height: 42)
                }
                Button { library.player.stop() } label: {
                    Image(systemName: "xmark").font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.4)).frame(width: 30, height: 42)
                }
            }
            Slider(value: Binding(get: { library.player.currentTime },
                                  set: { library.player.seek(to: $0) }),
                   in: 0...max(library.player.duration, 1))
                .tint(Color.seeleAccent)
            HStack {
                Text(library.player.currentTime.clockString)
                Spacer()
                Text(library.player.duration.clockString)
            }
            .font(.system(size: 9, design: .monospaced)).foregroundStyle(.white.opacity(0.35))
        }
        .padding(14)
        .background(Color.seelePanel, in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(.white.opacity(0.07), lineWidth: 1))
    }
}
