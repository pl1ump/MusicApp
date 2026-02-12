import SwiftUI

struct SongDetailView: View {
    @EnvironmentObject var player: PlayerService
    @Environment(\.dismiss) private var dismiss
    
    let song: Song
    @State private var dragOffset: CGFloat = 0
    var body: some View {
        VStack(spacing: 24) {
            header
            
            Spacer()
            
            detailImage
            
            titleSection
            
            progressBarAndTime
            
            controlSection
            
            Spacer()
        }
        .background(Color(.systemBackground))
        .offset(y: max(0, dragOffset))
        .gesture(
        DragGesture()
            .onChanged { value in
                if value.translation.height > 0 {
                    dragOffset = value.translation.height
                }
            }
            .onEnded { value in
                if value.translation.height > 100 {
                    withAnimation(.easeOut(duration: 0.15)) {
                            dragOffset = 600 
                        }
                    dismiss()
                } else {
                    withAnimation(.spring()) {
                        dragOffset = 0
                    }
                }
            })
        .onDisappear {
            dragOffset = 0
        }
    }
}

#Preview {
    SongDetailView(song: .preview)
        .environmentObject(PlayerService())
}

private extension SongDetailView {
    var detailImage: some View {
        ArtWorkItem(url: song.artworkURL(size: 600), size: UIScreen.main.bounds.width * 0.8, cornerRadius: 16)
    }
}


private extension SongDetailView {
    func timeString(from seconds: Double) -> String {
        guard seconds.isFinite else {
            return "00:00"
        }
        let minutes = Int(seconds)/60
        let secnds = Int(seconds)%60
        return String(format: "%02d:%02d", minutes, secnds)
    }
}

private extension SongDetailView {
    var header: some View {
        HStack {
            Button { dismiss()
            } label: {
                Image(systemName: "chevron.down")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.primary)
            }
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 25)
    }
}

private extension SongDetailView {
    var titleSection: some View {
        VStack(spacing: 6) {
            Text(song.trackName)
                .font(.title2)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
            
            Text(song.artistName)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal)
    }
}

private extension SongDetailView {
    var progressBarAndTime: some View {
        VStack(spacing: 8) {
            AudioProgressBarView(currentTime: player.currentTime, duration: player.duration)
                .frame(height: 4)
            
            HStack {
                Text(timeString(from: player.currentTime))
                Spacer()
                Text(timeString(from: player.duration))
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.horizontal)
    }
}

private extension SongDetailView {
    var controlSection: some View {
        HStack(spacing: 46) {
            Button {
                
            } label: {
                Image(systemName: "backward.fill")
                    .font(.system(size: 28))
            }
            
            Button {
                player.play(song: song)
            } label: {
                Image(systemName: player.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 64))
            }
            
            Button {
                
            } label: {
                Image(systemName: "forward.fill")
                    .font(.system(size: 28))
            }
        }
        .foregroundStyle(.primary)
        .padding(.top, 12)
    }
}
