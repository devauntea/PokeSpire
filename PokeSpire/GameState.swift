import SwiftUI

class GameState: ObservableObject {

    @Published var screen: GameScreen = .start
    @Published var player: PlayerPokemon?
    @Published var enemy: PlayerPokemon?
    @Published var map: [MapNode] = []
    @Published var currentNodeIndex = 0

    func startGame(with starter: PokemonCard) {
        player = PlayerPokemon(card: starter, currentHP: starter.maxHP)
        generateMap()
        screen = .map
    }

    func generateMap() {
        map = (0..<6).map { _ in
            MapNode(type: [.battle, .rest, .elite].randomElement()!)
        }
        currentNodeIndex = 0
    }

    func enterNode() {
        let node = map[currentNodeIndex]

        switch node.type {
        case .battle, .elite:
            startBattle(isElite: node.type == .elite)
        case .rest:
            screen = .rest
        }
    }

    func startBattle(isElite: Bool) {
        let enemyCard = pokemonCards.filter { $0.name != player?.card.name }.randomElement()!
        enemy = PlayerPokemon(
            card: enemyCard,
            currentHP: isElite ? enemyCard.maxHP + 30 : enemyCard.maxHP
        )
        player?.energy = 3
        screen = .battle
    }

    func playerAttack(_ attack: Attack) {
        guard var player = player, var enemy = enemy else { return }
        guard player.energy >= attack.cost else { return }

        player.energy -= attack.cost
        enemy.currentHP -= attack.damage

        if enemy.currentHP <= 0 {
            player.wins += 1
            checkEvolution()
            advanceMap()
            return
        }

        let enemyAttack = enemy.card.attacks.randomElement()!
        player.currentHP -= enemyAttack.damage

        if player.currentHP <= 0 {
            resetGame()
            return
        }

        self.player = player
        self.enemy = enemy
    }

    func checkEvolution() {
        guard var player = player else { return }
        guard player.wins >= 3, let evolveName = player.card.evolvesTo else { return }

        if let evolved = pokemonCards.first(where: { $0.name == evolveName }) {
            player.card = evolved
            player.currentHP = evolved.maxHP
            player.wins = 0
        }

        self.player = player
    }

    func advanceMap() {
        currentNodeIndex += 1
        screen = .map
    }

    func rest() {
        player?.currentHP = player?.card.maxHP ?? 0
        advanceMap()
    }

    func resetGame() {
        screen = .start
    }
}
