import SwiftUI

@Observable
final class Navigator {
    var path = NavigationPath()
    
    func navigateToScreen(screen: Screen) {
        path.append(screen)
    }
    
    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
}
