import SwiftUI

struct TrackRow: View {
    @EnvironmentObject private var library: MusicLibrary
    let track: Track

    private var isCurrent: Bool { library.player.currentTrack?.id == track.id }

    var body: some View {
        HStack(spacing: 13) {
            Button { library.player.play(track) } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 12).fill(
                        LinearGradient(colors: [Color.seeleAccent.opacity(0.28), Color.seeleAccent.opacity(0.07)],
                                       startPoint: .topLeading, endPoint: .bottomTrailing))
                    Image(systemName: isCurrent && library.player.isPlaying ? "waveform" : "music.note")
                        .font(.system(size: 17, weight: .medium)).foregroundStyle(Color.seeleAccent)
                }
                .frame(width: 52, height: 52)
            }
            VStack(alignment: .leading, spacing: 5) {
                Text(track.title).font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(isCurrent ? Color.seeleAccent : .white).lineLimit(1)
                Text(track.artist).font(.system(size: 12)).foregroundStyle(.white.opacity(0.42)).lineLimit(1)
            }
            Spacer()
            Text(track.duration > 0 ? track.duration.clockString : "—:—")
                .font(.system(size: 11, design: .monospaced)).foregroundStyle(.white.opacity(0.35))
            Button { library.toggleFavorite(track) } label: {
                Image(systemName: track.isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 15)).foregroundStyle(track.isFavorite ? Color.seeleAccent : .white.opacity(0.3))
                    .frame(width: 34, height: 40)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 9).padding(.vertical, 7)
        .background(isCurrent ? Color.white.opacity(0.045) : .clear,
                    in: RoundedRectangle(cornerRadius: 15))
    }
}
