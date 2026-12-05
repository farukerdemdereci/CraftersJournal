//
//  AllowedCategories.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

//Hangi item category'leri uygulamada craftable kabul ediyoruz

import Foundation

enum AllowedCategories {

    static let toolCategories: Set<String> = [
        "fishingrod",
        "pickaxe",
        "sickle",
        "siegehammer",
        "skinningknife",
        "stonehammer",
        "trackingtool",
        "woodaxe"
    ]


    static let gatheringGearCategories: Set<String> = [
        "wood_helmet",
        "wood_armor",
        "wood_shoes",
        "wood_backpack",

        "ore_helmet",
        "ore_armor",
        "ore_shoes",
        "ore_backpack",

        "fiber_helmet",
        "fiber_armor",
        "fiber_shoes",
        "fiber_backpack",

        "hide_helmet",
        "hide_armor",
        "hide_shoes",
        "hide_backpack",

        "rock_helmet",
        "rock_armor",
        "rock_shoes",
        "rock_backpack",

        "fish_helmet",
        "fish_armor",
        "fish_shoes",
        "fish_backpack"
    ]


    static let values: Set<String> = Set([
        "sword",
        "axe",
        "mace",
        "hammer",
        "spear",
        "dagger",
        "quarterstaff",
        "bow",
        "crossbow",
        "knuckles",
        "firestaff",
        "froststaff",
        "holystaff",
        "arcanestaff",
        "naturestaff",
        "cursestaff",
        "shapeshifterstaff",

        "plate_helmet",
        "plate_armor",
        "plate_shoes",

        "leather_helmet",
        "leather_armor",
        "leather_shoes",

        "cloth_helmet",
        "cloth_armor",
        "cloth_shoes",

        "shieldtype",
        "torchtype",
        "booktype",

        "bags",
        "capes",

        "food",
        "potions"
    ])
    .union(toolCategories)
    .union(gatheringGearCategories)


    static var filterValues: [String] {

        var categories = values

        categories.subtract(toolCategories)
        categories.subtract(gatheringGearCategories)

        categories.insert("tools")
        categories.insert("gathering_gear")

        return categories.sorted()
    }
}
