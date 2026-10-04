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
            
        case
            "sword",
            "bow",
            "arcanestaff",
            "leather_helmet",
            "leather_shoes":
            return .lymhurst
            
        case
            "hammer",
            "spear",
            "holystaff",
            "plate_helmet",
            "cloth_armor":
            return .fortSterling
            
        case
            "mace",
            "naturestaff",
            "firestaff",
            "leather_armor",
            "cloth_helmet":
            return .thetford
            
        case
            "axe",
            "quarterstaff",
            "froststaff",
            "plate_shoes",
            "shieldtype",
            "torchtype",
            "booktype":
            return .martlock
            
        case
            "crossbow",
            "dagger",
            "cursestaff",
            "plate_armor",
            "cloth_shoes":
            return .bridgewatch
            
        case
            "food",
            "knuckles",
            "shapeshifterstaff":
            return .caerleon
            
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
