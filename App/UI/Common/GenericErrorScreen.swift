import SwiftUI

internal struct GenericErrorScreen: View {
    
    let title: String
    let description: String
    
    init(title: String, description: String) {
        self.title = title
        self.description = description
    } 
    
    var body: some View {
        ContentUnavailableView {
            Label {
                Text(title)
            } icon :{
                
            }
        } description: {
            Text(description)
        } actions: {
            // retry cta will be added later
        }
    }
}
