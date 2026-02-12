import SwiftUI

struct AudioProgressBarView: View {
    let currentTime: Double
    let duration: Double
    
    private var progress: CGFloat {
        guard duration > 0,
              currentTime.isFinite,
              duration.isFinite else {
            return 0
        }
        return min(max(currentTime/duration, 0), 1)
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 4)
                
                Capsule()
                    .fill(Color.blue)
                    .frame(width: geo.size.width * progress, height: 4)
                    .animation(.linear(duration: 0.1), value: progress)
            }
        }
        .frame(height: 4)
    }
}

#Preview {
    AudioProgressBarView(currentTime: 30.00, duration: 60.00)
}
