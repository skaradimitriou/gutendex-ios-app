import SwiftUI

internal struct BookCoverImage: View {
    
    let url: URL?
    
    var body: some View {
        AsyncImage(url: url) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Image("BookPlaceholderImage").resizable().scaledToFill()
        }
        .aspectRatio(contentMode: .fill)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
