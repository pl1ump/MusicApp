import SwiftUI

struct SongRowView: View {
    let song: Song
    let isLiked: Bool
    let onLikeTap: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            trackImageView
            VStack(alignment: .leading, spacing: 4) {
                Text(song.trackName)
                    .font(.headline)
                Text(song.artistName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Button {
                onLikeTap()
            } label: {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .foregroundColor(isLiked ? .red : .gray)
                    .font(.system(size: 20))
                    .animation(.easeInOut(duration: 0.2), value: isLiked)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 6)
    }
}


private extension SongRowView {
    var trackImageView: some View {
        ZStack {
            if let songImage = song.artworkUrl100,
               let url = URL(string: songImage) {
                
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                        
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                        
                    case .failure:
                        placeholder
                        
                    @unknown default:
                        placeholder
                    }
                }
                
            } else {
                placeholder
            }
        }
        .frame(width: 60, height: 60)
        .cornerRadius(8)
        .clipped()
        
    }
    var placeholder: some View {
        Color.gray.opacity(0.3)
    }
}

#Preview {
    SongRowView(
        song: .preview,
        isLiked: true,
        onLikeTap: {}
    )
    .padding()
}
