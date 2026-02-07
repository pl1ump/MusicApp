import SwiftUI

struct ArtWorkItem: View {
    let url: URL?
    let size: CGFloat
    let cornerRadius: CGFloat
    var body: some View {
        ZStack {
            if let url {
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
        .frame(width: size, height: size)
        .cornerRadius(cornerRadius)
        .clipped()
    }
    private var placeholder: some View {
        Color.gray.opacity(0.3)
    }
}


#Preview {
    ArtWorkItem(url:URL(string: Song.preview.previewUrl ?? ""), size: 100, cornerRadius: 8)
}
