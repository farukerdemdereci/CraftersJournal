//
//  ResourceMarketNameMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 1.09.2026.
//

import Foundation

enum AODBResourceIDMapper {

    static func createResourcesName(_ uniqueName: String) -> String {

        guard let levelRange = uniqueName.range(of: "_LEVEL") else {
            return uniqueName
        }

        let level = String(
            uniqueName[levelRange.upperBound...]
        )

        return "\(uniqueName)@\(level)"
    }

    static func createResourceIconName(resource: Resource, variant: ItemVariant) -> String {

        let marketName = createResourcesName(resource.uniqueName)

        if variant.enchantment > 0, !marketName.contains("@"),
           resource.uniqueName.contains("_SET") {

            return "\(marketName)@\(variant.enchantment)"
        }

        return marketName
    }
}
