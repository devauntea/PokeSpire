import SwiftUI

struct RootView: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        switch game.screen {
        case .start: StartMenuView()
        case .map: MapView()
        case .battle: BattleView()
        case .rest: RestView()
        }
    }
}
