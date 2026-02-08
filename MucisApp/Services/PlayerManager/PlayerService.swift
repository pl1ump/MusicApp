
import Combine
import AVFoundation

@MainActor
final class PlayerService: ObservableObject, PlayerControlling {
    
    init() {
        configureAudioSession()
    }
    
    @Published var currentSong: Song?
    @Published var isPlaying = false
    @Published var currentTime: Double = 0
    @Published var duration: Double = 0
    
    private var player: AVPlayer?
    private var timeObserver: Any?
    
    private func configureAudioSession() {
            do {
                let session = AVAudioSession.sharedInstance()
                try session.setCategory(.playback, mode: .default)
                try session.setActive(true)
            } catch {
                print("Audio session error:", error)
            }
        }
    
    func play(song: Song) {
        
        if currentSong?.id == song.id {
            togglePausePlay()
            return
        }
        
        removeObserver()
        player?.pause()
        player = nil
        
        guard let urlString = song.previewUrl,
              let url = URL(string: urlString) else {
            return
        }
        
        let newPlayer = AVPlayer(url: url)
        player = newPlayer
        currentSong = song
        
        addTimeObserver()
        
        newPlayer.play()
        isPlaying = true
        
        if let item = newPlayer.currentItem {
            loadDuration(from: item)
        }
        
    }
    
    func togglePausePlay() {
        guard let player else {
            return
        }
        if isPlaying {
            player.pause()
        } else {
            player.play()
        }
        
        isPlaying.toggle()
    }
    
    func stop() {
        player?.pause()
        player = nil
        
        isPlaying = false
        currentSong = nil
        currentTime = 0
        duration = 0
        removeObserver()
    }
    
    private func loadDuration(from item: AVPlayerItem) {
        Task {
            do {
                let duration = try await item.asset.load(.duration)
                self.duration = duration.seconds
            } catch {
                print("Duration load error:", error)
            }
        }
    }
    
    private func removeObserver() {
        if let timeObserver = self.timeObserver {
            player?.removeTimeObserver(timeObserver)
            self.timeObserver = nil
        }
    }
    
    private func addTimeObserver() {
        removeObserver()
        guard let player else { return }
        let interval = CMTime(seconds: 0.1, preferredTimescale: 600)
        
        timeObserver = player.addPeriodicTimeObserver(
            forInterval: interval,
            queue: .main) { [weak self] time in
                guard let self else { return }
                    Task { @MainActor in
                        self.currentTime = time.seconds
                    }
            }
    }
    
}

