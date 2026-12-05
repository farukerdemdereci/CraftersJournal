//
//  CraftableItemsData.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

struct CraftableItemsData: Decodable {
    let weapons: [Item]
    let armor: [Item]
    let gatheringGear: [Item]
    let food: [Item]
    let potions: [Item]
    let offhands: [Item]
    let bags: [Item]
    let capes: [Item]
    let tools: [Item]
    let refining: [Item]
    let journals: [Journal]

    var items: [Item] {
        weapons
        + armor
        + gatheringGear
        + food
        + potions
        + offhands
        + bags
        + capes
        + tools
        + refining
    }
}
