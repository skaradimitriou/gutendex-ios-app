import SwiftUI

internal struct ShimmerBookListView: View {
    
    var body: some View {
        LazyVStack(spacing: 16) {
            ForEach(0..<10, id: \.self) { _ in
                ShimmerItemView()
            }
        }
    }
}

private struct ShimmerItemView: View {
    
    var body: some View {
        Color.clear
            .padding(16)
            .frame(height: 160)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ShimmerBookListView()
}
