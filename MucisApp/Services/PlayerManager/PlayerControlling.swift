import Combine
@MainActor
protocol PlayerControlling: AnyObject {
    var currentSong: Song? { get }
    var isPlaying: Bool { get }
    var currentTime: Double { get }
    var duration: Double { get }
    
    func play(song: Song)
    func togglePausePlay()
    func stop()
}
