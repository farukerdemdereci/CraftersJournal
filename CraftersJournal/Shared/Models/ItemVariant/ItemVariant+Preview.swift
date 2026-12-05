//
//  ItemVariant+Mock.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 10.10.2026.
//

import Foundation

#if DEBUG

extension ItemVariant {

    static let preview = ItemVariant(
        uniqueName: "T4_POTION_HEAL@1",
        displayName: "Healing Potion",
        tier: 4,
        enchantment: 1,
        category: "potions",
        recipes: []
    )
}

#endif
