//
//  JournalItemTypeMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

enum JournalItemTypeMapper {

    static func map(_ item: Item) -> JournalItemType? {

        switch item.kind {
        case "weapon":
            return item.twoHanded == true
                ? .twoHandedWeapon
                : .oneHandedWeapon

        case "armor":
            return .armor

        case "helmet":
            return .helmet

        case "shoes":
            return .shoes

        case "offhand":
            return .offhand

        case "bag":
            return .bag

        case "cape":
            return .cape

        case "tool":
            return .tool

        case "gatheringGear":
            return mapGatheringGear(item)

        default:
            return nil
        }
    }

    private static func mapGatheringGear(_ item: Item) -> JournalItemType? {

        if item.category.hasSuffix("_helmet") {
            return .helmet
        }

        if item.category.hasSuffix("_armor") {
            return .armor
        }

        if item.category.hasSuffix("_shoes") {
            return .shoes
        }

        if item.category.hasSuffix("_backpack") {
            return .bag
        }

        return nil
    }
}
