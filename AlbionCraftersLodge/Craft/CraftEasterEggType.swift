//
//  CraftEasterEggType.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 3.10.2026.
//

import Foundation

enum CraftEasterEggType {

    case sectumsempra
    case rocknyusuf
    case apoforeal
    case cambazz

    static func resolve(
        variant: ItemVariant,
        quantity: Int
    ) -> CraftEasterEggType? {

        guard
            quantity == 0,
            variant.tier == 4,
            variant.enchantment == 0
        else {
            return nil
        }

        if variant.displayName.localizedCaseInsensitiveContains(
            "Dawnsong"
        ) {
            return .sectumsempra
        }

        if variant.displayName.localizedCaseInsensitiveContains(
            "Permafrost Prism"
        ) {
            return .rocknyusuf
        }

        if variant.displayName.localizedCaseInsensitiveContains(
            "Mace"
        ) {
            return .apoforeal
        }
        
        if variant.displayName.localizedCaseInsensitiveContains(
            "Blight Staff"
        ) {
            return .cambazz
        }

        return nil
    }
}
