import SwiftUI

@main
struct PokemonCardGameApp: App {
    @StateObject var game = GameState()

    var body: some Scene {
        WindowGroup {
            RootView().environmentObject(game)
        }
    }
}
