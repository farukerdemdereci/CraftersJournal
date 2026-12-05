//
//  ItemVariant+Craft.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 2.10.2026.
//

import Foundation

extension ItemVariant {

    // MARK: - Craft City

    var craftCity: CraftCity? {
        CraftCityBonus.city(
            for: category
        )
    }


    // MARK: - Recipe

    func resolvedRecipe(defaultOutputAmount: Int = 1) -> ResolvedRecipe? {

        guard let recipe = recipes.first else {
            return nil
        }

        if enchantment == 0 {
            return ResolvedRecipe(
                resources: recipe.resources,
                outputAmount:
                    recipe.outputAmount
                    ?? defaultOutputAmount
            )
        }

        guard let enchantmentRecipe = recipe.enchantments.first(
            where: { enchantmentRecipe in
                enchantmentRecipe.level == enchantment
            }
        ) else {
            return nil
        }

        return ResolvedRecipe(
            resources: enchantmentRecipe.resources,
            outputAmount:
                enchantmentRecipe.outputAmount
                ?? recipe.outputAmount
                ?? defaultOutputAmount
        )
    }
}
