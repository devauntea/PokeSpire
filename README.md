# PokeSpire

A native iOS roguelike deckbuilder prototype — Pokémon-style creature cards crossed with
a *Slay the Spire*-style run structure. Built in SwiftUI as a fan/learning project.

## Concept

Pick a starter, then advance through a run of encounter nodes. Each battle is turn-based
and energy-gated: attacks cost energy, and both sides track HP until one is knocked out.
Rest nodes let you recover between fights.

## Architecture

The app is driven by a single observable state object rather than per-view state, so every
screen renders from one source of truth:

- **`GameState`** — an `ObservableObject` holding the current screen, player, enemy, map,
  and node index. Owns run generation, node entry, battle start, and attack resolution.
- **`GameScreen`** — enum driving which view is presented (`start`, `map`, `battle`, `rest`, `end`).
- **`MapNode` / `NodeType`** — a run is a sequence of six nodes, each randomly typed
  `battle`, `rest`, or `elite`.
- **`PokemonCard` / `Attack` / `PlayerPokemon`** — card data (max HP, attack list, evolution
  target) separated from per-run mutable state (current HP, energy).

Views (`RootView`, `StartMenuView`, `MapView`, `BattleView`, `RestView`, `CardDisplay`,
`HPBarView`) are small and composable, each reading from the shared `GameState` via
`@EnvironmentObject`.

## Requirements

- Xcode 16+
- iOS 18 SDK / Swift 5.9+

## Running

```bash
open PokeSpire.xcodeproj
```

Select an iOS simulator and run.

## Status

Prototype. The core loop (start → map → battle/rest → end) is playable. Test targets are
scaffolded but not yet populated. Pokémon is a trademark of Nintendo/Game Freak; this is a
non-commercial learning project and is not affiliated with or endorsed by them.
