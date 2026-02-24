import SwiftUI

struct SongRowView: View {
    let song: Song
    let isLiked: Bool
    let onLikeTap: () -> Void
    let onRowTap: () -> Void
    let onPauseButtonTap: () -> Void
    let currentSong: Song?
    let isPlaying: Bool
    
    
    var body: some View {
        ZStack {
            Button(action: onRowTap) {
                HStack(spacing: 12) {
                    ArtWorkItem(url: song.artworkUrl100.flatMap(URL.init), size: 60, cornerRadius: 8)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(song.trackName).font(.headline)
                        Text(song.artistName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .foregroundColor(currentSong?.id == song.id ? .blue : .primary)
                    
                    Spacer()
                    
                    
                    Color.clear.frame(width: currentSong?.id == song.id ? 72 : 36, height: 1)
                }
                .padding(.vertical, 6)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("song_row_\(song.id)")
          
            HStack(spacing: 12) {
                Spacer()
                
                Button(action: onLikeTap) {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundColor(isLiked ? .red : .gray)
                        .font(.system(size: 20))
                        .animation(.easeInOut(duration: 0.2), value: isLiked)
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("song_row_like_\(song.id)")
                
                if currentSong?.id == song.id {
                    Button(action: onPauseButtonTap) {
                        Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .foregroundColor(.blue)
                            .font(.system(size: 24))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.trailing, 0)
        }
    }
}


#Preview {
    SongRowView(
        song: .preview,
        isLiked: true,
        onLikeTap: {},
        onRowTap: {},
        onPauseButtonTap: {},
        currentSong: .preview,
        isPlaying: false
    )
    .padding()
}
