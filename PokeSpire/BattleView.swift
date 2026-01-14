import SwiftUI

struct BattleView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        if let player = game.player, let enemy = game.enemy {
            VStack(spacing: 15) {

                Text("Enemy \(enemy.card.name)")
                HPBarView(current: enemy.currentHP, max: enemy.card.maxHP)

                Divider()

                Text("\(player.card.name) Energy: \(player.energy)")
                HPBarView(current: player.currentHP, max: player.card.maxHP)

                ForEach(player.card.attacks) { attack in
                    Button("\(attack.name) (\(attack.cost))") {
                        game.playerAttack(attack)
                    }
                }
            }
            .padding()
        }
    }
}
