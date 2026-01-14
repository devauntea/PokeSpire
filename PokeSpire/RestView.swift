import SwiftUI

struct RestView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(spacing: 20) {
            Text("Rest Site")
            Button("Heal to Full") {
                game.rest()
            }
        }
    }
}
