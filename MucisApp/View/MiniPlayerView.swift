import SwiftUI

struct MiniPlayerView: View {
    let artist: String
    let track: String
    let artWorkURL: URL?
    let isPlaying: Bool
    let currentTime: Double
    let duration: Double
    let onTap: () -> Void
    let onPlayPauseToggle: () -> Void
    
    var body: some View {
        
        VStack(spacing: 6) {
            HStack {
                ArtWorkItem(url: artWorkURL, size: 44, cornerRadius: 5)
                    .padding(.trailing, 10)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(track)
                        .font(.subheadline)
                        .lineLimit(1)
                    
                    Text(artist)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Button {
                    onPlayPauseToggle()
                } label: {
                    Image(systemName: isPlaying ? "pause.fill":"play.fill")
                }
            }
            .padding(.horizontal)
            
            AudioProgressBarView(currentTime: currentTime, duration: duration)
        }
        .padding(.vertical, 8)
        .background(.ultraThinMaterial)
        .onTapGesture {
            onTap()
        }
        
    }
}

#Preview {
    MiniPlayerView(artist: "Pencil", track: "Pen", artWorkURL: URL(string: "image"), isPlaying: true, currentTime: 5.0, duration: 30.0, onTap: {}, onPlayPauseToggle: {})
}
