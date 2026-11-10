//
//  CraftBonus.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

import Foundation

enum CraftCityBonus {

    static func city(for category: String) -> CraftCity? {
        switch category {

        // MARK: - Lymhurst

        case
            "sword",
            "bow",
            "arcanestaff",
            "leather_helmet",
            "leather_shoes":
            return .lymhurst


        // MARK: - Fort Sterling

        case
            "hammer",
            "spear",
            "holystaff",
            "plate_helmet",
            "cloth_armor":
            return .fortSterling


        // MARK: - Thetford

        case
            "mace",
            "naturestaff",
            "firestaff",
            "leather_armor",
            "cloth_helmet":
            return .thetford


        // MARK: - Martlock

        case
            "axe",
            "quarterstaff",
            "froststaff",
            "plate_shoes",
            "shieldtype",
            "torchtype",
            "booktype":
            return .martlock


        // MARK: - Bridgewatch

        case
            "crossbow",
            "dagger",
            "cursestaff",
            "plate_armor",
            "cloth_shoes":
            return .bridgewatch


        // MARK: - Caerleon

        case
            "food",
            "knuckles",
            "shapeshifterstaff",

            // Gathering Gear

            "ore_helmet",
            "ore_armor",
            "ore_shoes",
            "ore_backpack",

            "wood_helmet",
            "wood_armor",
            "wood_shoes",
            "wood_backpack",

            "rock_helmet",
            "rock_armor",
            "rock_shoes",
            "rock_backpack",

            "fiber_helmet",
            "fiber_armor",
            "fiber_shoes",
            "fiber_backpack",

            "hide_helmet",
            "hide_armor",
            "hide_shoes",
            "hide_backpack",

            "fish_helmet",
            "fish_armor",
            "fish_shoes",
            "fish_backpack",

            // Tools

            "pickaxe",
            "stonehammer",
            "woodaxe",
            "sickle",
            "skinningknife",
            "fishingrod",
            "siegehammer",
            "trackingtool":
            return .caerleon


        // MARK: - Brecilien

        case
            "capes",
            "bags",
            "potions":
            return .brecilien


        default:
            return nil
        }
    }
}
