//
//  JournalFameData.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

enum JournalFameData {

    static func famePerCraft(
        tier: Int,
        enchantment: Int,
        itemType: JournalItemType
    ) -> Int? {

        guard let baseFame = baseFame(for: tier),
              let enchantmentMultiplier = enchantmentMultiplier(for: enchantment)
        else {
            return nil
        }

        return Int(
            Double(baseFame)
            * itemType.multiplier
            * Double(enchantmentMultiplier)
        )
    }

    static func capacity(for tier: Int) -> Int? {
        switch tier {
        case 4:
            return 3600
        case 5:
            return 7200
        case 6:
            return 14400
        case 7:
            return 28380
        case 8:
            return 58590
        default:
            return nil
        }
    }

    private static func baseFame(for tier: Int) -> Int? {
        switch tier {
        case 4:
            return 720
        case 5:
            return 2880
        case 6:
            return 8640
        case 7:
            return 20640
        case 8:
            return 44640
        default:
            return nil
        }
    }

    private static func enchantmentMultiplier(for enchantment: Int) -> Int? {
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
