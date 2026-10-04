//
//  ItemVariantMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

import Foundation

enum ItemVariantMapper {

    static func createVariants(_ item: Item) -> [ItemVariant] {

        var variants = [
            createVariant(from: item, recipes: item.recipes)
        ]

        for enchantment in item.enchantments ?? [] {
            variants.append(
                createVariant(from: item, enchantment: enchantment, recipes: enchantment.recipes)
            )
        }

        return variants
    }

    private static func createVariant(from item: Item, enchantment: Enchantment? = nil, recipes: [Recipe]) -> ItemVariant {

        let enchantmentLevel = Int( enchantment?.level ?? "0") ?? 0

        let uniqueName = enchantmentLevel > 0 ? "\(item.uniqueName)@\(enchantmentLevel)" : item.uniqueName

        let displayName = enchantment?.displayName ?? item.displayName ?? uniqueName

        return ItemVariant(
            uniqueName: uniqueName,
            displayName: displayName,
            tier: Int(item.tier) ?? 0,
            enchantment: enchantmentLevel,
            category: item.category,
            recipes: recipes
        )
    }
    
    static func createCraftableVariants(from items: [Item]) -> [ItemVariant] {

        items
            .filter {
                AllowedCategories.values.contains($0.category) &&
                !$0.uniqueName.contains("_ARTEFACT_") &&
                !$0.uniqueName.hasSuffix("_BP") &&
                !$0.uniqueName.hasPrefix("UNIQUE_")
            }
            .flatMap {
                createVariants($0)
            }
            .filter {
                !$0.recipes.isEmpty
            }
    }
}
