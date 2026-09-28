//
//  ItemVariant.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

import Foundation

struct ItemVariant {
    let uniqueName: String
    let displayName: String
    let tier: Int
    let enchantment: Int
    let category: String
    let recipes: [Recipe]
}

extension ItemVariant {
    var craftCity: City? {
        CityCraftBonus.city(for: category)
    }
}

extension ItemVariant {
    static let mock = ItemVariant(
        uniqueName: "T4_POTION_HEAL@1",
        displayName: "Healing Potion",
        tier: 4,
        enchantment: 1,
        category: "potions",
        recipes: []
    )
}
