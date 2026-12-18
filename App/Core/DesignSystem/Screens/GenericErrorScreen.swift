import SwiftUI

internal class ButtonParams {
    
    let text: String
    let onAction: () -> Void
    
    init(text: String, onAction: @escaping () -> Void) {
        self.text = text
        self.onAction = onAction
    }
}

internal struct GenericErrorScreen: View {
    
    let title: String
    let description: String
    let buttonParams: ButtonParams?
    
    init(title: String, description: String, buttonParams: ButtonParams?=nil) {
        self.title = title
        self.description = description
        self.buttonParams = buttonParams
    }
    
    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            Text(title)
                .font(.title2)
                .bold()
                .foregroundStyle(.primary)
            
            Text(description)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
            
            if let buttonParams {
                Button(action: buttonParams.onAction) {
                    Text(buttonParams.text)
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
        }
    }
}

#Preview {
    GenericErrorScreen(
        title: "This is my title",
        description: "This is my description",
        buttonParams: ButtonParams(
            text: "Cta text",
            onAction: {}
        )
    )
}
