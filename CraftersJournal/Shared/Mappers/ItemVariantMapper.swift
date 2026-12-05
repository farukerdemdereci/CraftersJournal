//
//  ItemVariantMapper.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.08.2026.
//

// local items.json verisini uygulamanın kullandığı ItemVariant modeline çeviriyor

import Foundation

enum ItemVariantMapper {

    static func createVariants(from item: Item) -> [ItemVariant] {

        var variants: [ItemVariant] = []

        variants.append(
            createVariant(
                from: item,
                enchantment: 0
            )
        )

        let enchantmentLevels = Set(
            item.recipes.flatMap { recipe in
                recipe.enchantments.map { enchantment in
                    enchantment.level
                }
            }
        )
        .sorted()

        for enchantmentLevel in enchantmentLevels {
            variants.append(
                createVariant(
                    from: item,
                    enchantment: enchantmentLevel
                )
            )
        }

        return variants
    }


    private static func createVariant(from item: Item, enchantment: Int) -> ItemVariant {

        let uniqueName: String

        if enchantment > 0 {
            uniqueName = "\(item.uniqueName)@\(enchantment)"
        } else {
            uniqueName = item.uniqueName
        }

        return ItemVariant(
            uniqueName: uniqueName,
            displayName: item.displayName,
            tier: item.tier,
            enchantment: enchantment,
            category: item.category,
            recipes: item.recipes
        )
    }


    static func createCraftableVariants(from items: [Item]) -> [ItemVariant] {

        items
            .filter { item in
                AllowedCategories.values.contains(
                    item.category
                )
            }
            .flatMap { item in
                createVariants(
                    from: item
                )
            }
    }
}
