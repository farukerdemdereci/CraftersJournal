//
//  ResourceMarketResolver.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 11.09.2026.
//

import Foundation

enum ResourceMarketResolver {

    static func marketIDs(for variants: [ItemVariant]) -> [String] {
        var resourceIDs: Set<String> = []

        for variant in variants {
            for recipe in variant.recipes {
                for resource in recipe.resources {

                    let marketName = AODBResourceIDMapper.createResourcesName(resource.uniqueName)

                    resourceIDs.insert(marketName)

                    if variant.enchantment > 0 && !marketName.contains("@") {
                        let enchantedMarketName = "\(marketName)@\(variant.enchantment)"

                        resourceIDs.insert(enchantedMarketName)
                    }
                }
            }
        }

        return Array(resourceIDs)
    }

    static func marketName(for resource: Resource, variant: ItemVariant, availablePrices: [String: Int]) -> String {
        let baseMarketName = AODBResourceIDMapper.createResourcesName(resource.uniqueName)

        guard variant.enchantment > 0, !baseMarketName.contains("@") else {
            return baseMarketName
        }

        let enchantedMarketName = "\(baseMarketName)@\(variant.enchantment)"

        if availablePrices[enchantedMarketName] != nil {
            return enchantedMarketName
        }

        return baseMarketName
    }
}
