//
//  ItemFixtures.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 27.11.2026.
//

import Foundation
@testable import AlbionCraftersLodge

enum ItemFixtures { // Fixtures hazirlanmis ornek test verisidir.

    static func makeSword(category: String) -> Item {
        Item(
            uniqueName: "T4_MAIN_SWORD",
            displayName: "Broadsword",
            tier: 4,
            kind: "weapon",
            category: category,
            twoHanded: false,
            craftOutputAmount: 1,
            recipes: [
                Recipe(
                    outputAmount: 1,
                    resources: [],
                    enchantments: [
                        Enchanment(
                            level: 1,
                            outputAmount: 1,
                            resources: []
                        ),
                        Enchanment(
                            level: 2,
                            outputAmount: 1,
                            resources: []
                        )
                    ]
                )
            ]
        )
    }
    
    static func makeData(
        weapons: [Item] = [],
        armor: [Item] = [],
        gatheringGear: [Item] = [],
        food: [Item] = [],
        potions: [Item] = [],
        offhands: [Item] = [],
        bags: [Item] = [],
        capes: [Item] = [],
        tools: [Item] = [],
        refining: [Item] = [],
        journals: [Journal] = []
    ) -> CraftableItemsData {
        CraftableItemsData(
            weapons: weapons,
            armor: armor,
            gatheringGear: gatheringGear,
            food: food,
            potions: potions,
            offhands: offhands,
            bags: bags,
            capes: capes,
            tools: tools,
            refining: refining,
            journals: journals
        )
    }
}
