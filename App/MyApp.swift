import SwiftUI

@main struct MyApp: App {
    
    @State private var router = Navigator()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeScreen()
                    .navigationDestination(for: Screen.self) { screen in
                        switch screen {
                        case .detail(let id):
                            DetailsScreen(bookId: id)
                        }
                    }
            }.environment(router)
        }
    }
}
