import SwiftUI

struct MapView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack {
            Text("Map Node \(game.currentNodeIndex + 1)")
            Button("Enter") {
                game.enterNode()
            }
        }
    }
}
