//
//  CraftItemDetailViewModel+Mock.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 2.10.2026.
//

import Foundation

extension CraftItemDetailViewModel {

    convenience init(
        previewVariant: ItemVariant
    ) {
        self.init(
            variant: previewVariant
        )

        let resources = [
            CraftResourceRequirement(
                resourceID: "T4_METALBAR_LEVEL3",
                displayName: "Exceptional Steel Bar",
                baseAmount: 2000,
                requiredAmount: 1511
            ),
            CraftResourceRequirement(
                resourceID: "T4_LEATHER_LEVEL3",
                displayName: "Exceptional Worked Leather",
                baseAmount: 1200,
                requiredAmount: 908
            ),
            CraftResourceRequirement(
                resourceID: "T4_ARTEFACT_MAIN_SWORD_LEVEL1",
                displayName: "Adept's Demonic Blade",
                baseAmount: 100,
                requiredAmount: 100
            )
        ]

        let resourceCosts = [
            CraftResourceCost(
                resourceID: "T4_METALBAR_LEVEL3",
                displayName: "Exceptional Steel Bar",
                requiredAmount: 1511,
                city: "Thetford",
                unitPrice: 7356
            ),
            CraftResourceCost(
                resourceID: "T4_LEATHER_LEVEL3",
                displayName: "Exceptional Worked Leather",
                requiredAmount: 908,
                city: "Bridgewatch",
                unitPrice: 7993
            ),
            CraftResourceCost(
                resourceID: "T4_ARTEFACT_MAIN_SWORD_LEVEL1",
                displayName: "Adept's Demonic Blade",
                requiredAmount: 100,
                city: "Lymhurst",
                unitPrice: 6969
            )
        ]

        let result = CraftCalculationResult(
            quantity: 100,
            returnRate: 0.248,
            resources: resources,
            resourceCosts: resourceCosts
        )
    }
}
