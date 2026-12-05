//
//  CategoryImageResolver.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

enum OpportunityCategoryImageResolver {

    static func imageName(
        for category: String
    ) -> String {

        switch category {

        case "sword":
            return "sword"

        case "axe":
            return "axe"

        case "mace":
            return "mace"

        case "hammer":
            return "hammer"

        case "spear":
            return "spear"

        case "dagger":
            return "dagger"

        case "quarterstaff":
            return "quarterstaff"

        case "bow":
            return "bow"

        case "crossbow":
            return "crossbow"

        case "knuckles":
            return "knuckles"

        case "firestaff":
            return "fire_staff"

        case "froststaff":
            return "frost_staff"

        case "holystaff":
            return "holy_staff"

        case "arcanestaff":
            return "arcane_staff"

        case "naturestaff":
            return "nature_staff"

        case "cursestaff":
            return "cursed_staff"

        case "shapeshifterstaff":
            return "shapeshifter_staff"

        case "plate_helmet":
            return "helmet"

        case "plate_armor":
            return "armor"

        case "plate_shoes":
            return "boots"

        case "leather_helmet":
            return "hood"

        case "leather_armor":
            return "jacket"

        case "leather_shoes":
            return "shoes"

        case "cloth_helmet":
            return "cowl"

        case "cloth_armor":
            return "robe"

        case "cloth_shoes":
            return "sandals"

        case "food":
            return "food"

        case "potions":
            return "potion"

        case "shieldtype":
            return "shield"

        case "torchtype":
            return "torch"

        case "booktype":
            return "tome"

        case "bags":
            return "bag"

        case "capes":
            return "cape"

        case "tools":
            return "tool"

        case "gathering_gear":
            return "gathering_gear"

        default:
            return ""
        }
    }
}
