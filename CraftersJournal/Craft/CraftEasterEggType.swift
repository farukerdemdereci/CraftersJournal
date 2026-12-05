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
    case glanced
    case kirikkalp39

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

        if variant.displayName.localizedCaseInsensitiveContains(
            "Broadsword"
        ) {
            return .glanced
        }

        if variant.displayName.localizedCaseInsensitiveContains(
            "Longbow"
        ) {
            return .kirikkalp39
        }

        return nil
    }
}
