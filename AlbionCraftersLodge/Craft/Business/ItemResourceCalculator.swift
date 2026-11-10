//
//  ItemResourceCalculator.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 14.10.2026.
//

import Foundation

struct ItemResourceCalculator {

    // MARK: - Public Methods

    func calculate(
        recipe: ResolvedRecipe,
        craftCount: Int,
        isFocusEnabled: Bool,
        dailyProductionBonus: Int
    ) -> [RequiredResource] {

        guard craftCount > 0 else {
            return []
        }


        let returnRate =
            calculateReturnRate(
                isFocusEnabled:
                    isFocusEnabled,
                dailyProductionBonus:
                    dailyProductionBonus
            )


        return recipe.resources.map { resource in

            let baseAmount =
                resource.count
                * craftCount


            let requiredAmount =
                calculateRequiredAmount(
                    resource:
                        resource,
                    craftCount:
                        craftCount,
                    returnRate:
                        returnRate
                )


            return RequiredResource(
                uniqueName:
                    resource.uniqueName,

                displayName:
                    resource.displayName,

                tier:
                    resource.tier,

                baseAmount:
                    baseAmount,

                requiredAmount:
                    requiredAmount,

                isReturnable:
                    resource.isReturnable
            )
        }
    }


    func calculateReturnRate(
        isFocusEnabled: Bool,
        dailyProductionBonus: Int
    ) -> Double {

        let baseBonus =
            isFocusEnabled
            ? 92.0
            : 33.0


        let totalBonus =
            baseBonus
            + Double(
                dailyProductionBonus
            )


        return totalBonus
            / (
                100.0
                + totalBonus
            )
    }


    // MARK: - Private Methods

    private func calculateRequiredAmount(
        resource: Resource,
        craftCount: Int,
        returnRate: Double
    ) -> Int {

        let totalAmount =
            resource.count
            * craftCount


        guard resource.isReturnable else {

            return totalAmount
        }


        guard craftCount > 1 else {

            return resource.count
        }


        /*
         The resources returned from the final craft
         cannot be reused for the requested batch.

         Therefore, resource return is calculated only
         from the resources consumed by the first
         craftCount - 1 crafts.
         */

        let reusableCraftAmount =
            resource.count
            * (craftCount - 1)


        let expectedReturnedAmount =
            Double(
                reusableCraftAmount
            )
            * returnRate


        /*
         totalAmount is an integer.

         Subtracting floor(returned) is equivalent to
         rounding the required purchase amount upward.

         Example:

         80 total
         17.85 expected return

         80 - floor(17.85)
         = 63
         */

        let returnedAmount =
            Int(
                floor(
                    expectedReturnedAmount
                )
            )


        return max(
            resource.count,
            totalAmount
            - returnedAmount
        )
    }
}
