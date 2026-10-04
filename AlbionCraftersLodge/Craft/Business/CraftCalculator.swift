//
//  CraftCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation

enum CraftCalculator {

    static func calculate(
        variant: ItemVariant,
        quantity: Int,
        useFocus: Bool,
        dailyProductionBonus: DailyProductionBonus
    ) -> CraftCalculationResult {

        guard quantity > 0, let recipe = variant.recipes.first
        else {
            return CraftCalculationResult(
                quantity: quantity,
                returnRate: 0,
                resources: [],
                resourceCosts: []
            )
        }

        let returnRate = calculateReturnRate(
            useFocus: useFocus,
            dailyProductionBonus: dailyProductionBonus
        )

        let resources: [CraftResourceRequirement] = recipe.resources.compactMap { resource -> CraftResourceRequirement? in

            guard let count = Int(resource.count) else {
                return nil
            }

            let resourceID = resourceID(for: resource)

            let baseAmount = count * quantity

            let requiredAmount =
                calculateRequiredAmount(
                    quantity: quantity,
                    requiredPerCraft: count,
                    returnRate: returnRate,
                    canReturn: resource.maxReturnAmount != "0"
                )

            return CraftResourceRequirement(
                resourceID: resourceID,
                displayName: resource.uniqueName,
                baseAmount: baseAmount,
                requiredAmount: requiredAmount
            )
        }

        return CraftCalculationResult(
            quantity: quantity,
            returnRate: returnRate,
            resources: resources,
            resourceCosts: []
        )
    }

    private static func resourceID(
        for resource: Resource
    ) -> String {

        let baseResourceID =
            AODBResourceIDMapper.createResourcesName(
                resource.uniqueName
            )

        guard
            !baseResourceID.contains("@"),
            let enchantmentLevel = Int(
                resource.enchantmentLevel ?? "0"
            ),
            enchantmentLevel > 0
        else {
            return baseResourceID
        }

        return "\(baseResourceID)@\(enchantmentLevel)"
    }

    private static func calculateReturnRate(
        useFocus: Bool,
        dailyProductionBonus: DailyProductionBonus
    ) -> Double {

        var productionBonus = useFocus ? 92.0 : 33.0
        productionBonus += Double(dailyProductionBonus.rawValue)

        return productionBonus / (100.0 + productionBonus)
    }

    private static func calculateRequiredAmount(
        quantity: Int,
        requiredPerCraft: Int,
        returnRate: Double,
        canReturn: Bool
    ) -> Int {

        let baseAmount = quantity * requiredPerCraft

        guard canReturn else {
            return baseAmount
        }

        var low = requiredPerCraft
        var high = baseAmount

        while low < high {
            let mid = (low + high) / 2

            if canCraft(
                quantity: quantity,
                availableResources: mid,
                requiredPerCraft: requiredPerCraft,
                returnRate: returnRate
            ) {
                high = mid
            } else {
                low = mid + 1
            }
        }

        return low
    }

    private static func canCraft(
        quantity: Int,
        availableResources: Int,
        requiredPerCraft: Int,
        returnRate: Double
    ) -> Bool {

        var resources = availableResources
        var crafted = 0

        while resources >= requiredPerCraft && crafted < quantity {

            let remainingCrafts = quantity - crafted

            let craftCount = min(
                resources / requiredPerCraft,
                remainingCrafts
            )

            let usedResources = craftCount * requiredPerCraft
            let leftoverResources = resources - usedResources
            let returnedResources =
                Int(Double(usedResources) * returnRate)

            crafted += craftCount

            resources =
                leftoverResources + returnedResources
        }

        return crafted >= quantity
    }
}
