import SwiftUI

internal struct DetailsShimmerLoading : View {
    
    var body: some View {
        VStack(alignment: .center ,spacing: 0) {
            Color(.secondarySystemBackground)
                .frame(height: 200)
            
            VStack(alignment: .center, spacing: 8){
                Color(.secondarySystemBackground)
                    .frame(height: 32)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                
                Color(.secondarySystemBackground)
                    .frame(height: 24)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                
                Color(.secondarySystemBackground)
                    .frame(height: 48)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.vertical, 24)
                
                Color(.secondarySystemBackground)
                    .frame(height: 32)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                
                ForEach(0..<5, id: \.self) { _ in
                    Color(.secondarySystemBackground)
                        .frame(height: 16)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }.padding(16)
            
            Spacer()
            
            HStack {
                Color(.secondarySystemBackground)
                    .frame(height: 48)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(16)
            }
            .padding(.vertical, 16)
        }
    }
}

#Preview {
    DetailsShimmerLoading()
}
