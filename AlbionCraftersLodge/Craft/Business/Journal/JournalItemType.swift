//
//  JournalItemType.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.10.2026.
//

import Foundation

enum JournalItemType {
    case twoHandedWeapon
    case oneHandedWeapon
    case armor
    case helmet
    case shoes
    case offhand
    case bag
    case cape
    case tool

    var multiplier: Double {
        switch self {
        case .twoHandedWeapon:
            return 1.0

        case .oneHandedWeapon:
            return 0.75

        case .armor,
             .bag:
            return 0.5

        case .helmet,
             .shoes,
             .offhand,
             .cape,
             .tool:
            return 0.25
        }
    }

    func enchantmentMultiplier(for enchantment: Int) -> Int? {
        switch enchantment {
        case 0:
            return 1
        case 1:
            return 2
        case 2:
            return 4
        case 3:
            return 8
        case 4:
            return 16
        default:
            return nil
        }
    }
}
