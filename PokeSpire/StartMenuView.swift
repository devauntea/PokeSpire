import SwiftUI

struct StartMenuView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        VStack(spacing: 20) {
            Text("Choose Starter").font(.largeTitle)
            ForEach(pokemonCards.prefix(3)) { card in
                Button(card.name) {
                    game.startGame(with: card)
                }
            }
        }
    }
}
