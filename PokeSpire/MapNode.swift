//
//  NodeType.swift
//  PokeSpire
//
//  Created by BigBobby on 12/19/25.
//


enum NodeType {
    case battle
    case rest
    case elite
}

struct MapNode: Identifiable {
    let id = UUID()
    let type: NodeType
}
