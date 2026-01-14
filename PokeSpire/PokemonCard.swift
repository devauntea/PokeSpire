struct PokemonCard: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let maxHP: Int
    let attacks: [Attack]
    let evolvesTo: String?
}
