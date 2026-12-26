import Testing
import SwiftUI
import SnapshotTesting
@testable import GutendexIosApp

@MainActor
struct DetailsScreenTests {
    
    @Test
    func `given screen is loading, when fetching book info, then display loading screen state`() async throws {
        let screen = DetailsScreenContent(state: .loading)
        
        assertSnapshot(
            of: screen,
            as: .image(layout: .device(config: .iPhone13Pro))
        )
    }
    
    @Test
    func `given screen is loading, when fetching book info and it succeeds, then display content screen state`() async throws {
        let screen = DetailsScreenContent(state: .content(book: getDummyBook(id: 1)))
        
        assertSnapshot(
            of: screen,
            as: .image(layout: .device(config: .iPhone13Pro))
        )
    }
    
    @Test
    func `given screen is loading, when fetching book info and it fails, then display error screen state`() async throws {
        let screen = DetailsScreenContent(state: .error)
        
        assertSnapshot(
            of: screen,
            as: .image(layout: .device(config: .iPhone13Pro))
        )
    }
}
