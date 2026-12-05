import Foundation
import SwiftUI


struct Opportunity:
    Identifiable,
    Codable {

    let id:
        String

    let displayName:
        String

    let tier:
        Int

    let enchantment:
        Int

    let craftCost:
        Double

    let salePrice:
        Double

    let saleCityID:
        Int?

    let salePriceHistoryDays:
        Int?

    let salePrices:
        [OpportunitySaleCityPrice]

    let resourceReturnValue:
        Double

    let profit:
        Double

    let profitMargin:
        Double

    let liquidity:
        OpportunityLiquidity


    init(
        id: String,
        displayName: String,
        tier: Int,
        enchantment: Int,
        craftCost: Double,
        salePrice: Double,
        saleCityID: Int? = nil,
        salePriceHistoryDays: Int? = nil,
        salePrices: [OpportunitySaleCityPrice] = [],
        resourceReturnValue: Double,
        profit: Double,
        profitMargin: Double,
        liquidity: OpportunityLiquidity
    ) {

        self.id =
            id

        self.displayName =
            displayName

        self.tier =
            tier

        self.enchantment =
            enchantment

        self.craftCost =
            craftCost

        self.salePrice =
            salePrice

        self.saleCityID =
            saleCityID

        self.salePriceHistoryDays =
            salePriceHistoryDays

        self.salePrices =
            salePrices

        self.resourceReturnValue =
            resourceReturnValue

        self.profit =
            profit

        self.profitMargin =
            profitMargin

        self.liquidity =
            liquidity
    }


    enum CodingKeys:
        String,
        CodingKey {

        case id

        case displayName =
            "display_name"

        case tier
        case enchantment

        case craftCost =
            "craft_cost"

        case salePrice =
            "sale_price"

        case saleCityID =
            "sale_city_id"

        case salePriceHistoryDays =
            "sale_price_history_days"

        case salePrices =
            "sale_prices"

        case resourceReturnValue =
            "resource_return_value"

        case profit

        case profitMargin =
            "profit_margin"

        case liquidityLevel =
            "liquidity_level"

        case liquidityHistoryDays =
            "liquidity_history_days"
    }


    init(
        from decoder: Decoder
    ) throws {

        let container =
            try decoder.container(
                keyedBy:
                    CodingKeys.self
            )


        id =
            try container.decode(
                String.self,
                forKey:
                    .id
            )


        displayName =
            try container.decode(
                String.self,
                forKey:
                    .displayName
            )


        tier =
            try container.decode(
                Int.self,
                forKey:
                    .tier
            )


        enchantment =
            try container.decode(
                Int.self,
                forKey:
                    .enchantment
            )


        craftCost =
            try container.decode(
                Double.self,
                forKey:
                    .craftCost
            )


        salePrice =
            try container.decode(
                Double.self,
                forKey:
                    .salePrice
            )


        saleCityID =
            try container.decodeIfPresent(
                Int.self,
                forKey:
                    .saleCityID
            )


        salePriceHistoryDays =
            try container.decodeIfPresent(
                Int.self,
                forKey:
                    .salePriceHistoryDays
            )


        salePrices =
            try container.decodeIfPresent(
                [OpportunitySaleCityPrice].self,
                forKey:
                    .salePrices
            )
            ??
            []


        resourceReturnValue =
            try container.decode(
                Double.self,
                forKey:
                    .resourceReturnValue
            )


        profit =
            try container.decode(
                Double.self,
                forKey:
                    .profit
            )


        profitMargin =
            try container.decode(
                Double.self,
                forKey:
                    .profitMargin
            )


        liquidity =
            OpportunityLiquidity(
                liquidityLevel:
                    try container.decode(
                        OpportunityLiquidityLevel.self,
                        forKey:
                            .liquidityLevel
                    ),

                liquidityHistoryDays:
                    try container.decodeIfPresent(
                        Int.self,
                        forKey:
                            .liquidityHistoryDays
                    )
            )
    }


    func encode(
        to encoder: Encoder
    ) throws {

        var container =
            encoder.container(
                keyedBy:
                    CodingKeys.self
            )


        try container.encode(
            id,
            forKey:
                .id
        )


        try container.encode(
            displayName,
            forKey:
                .displayName
        )


        try container.encode(
            tier,
            forKey:
                .tier
        )


        try container.encode(
            enchantment,
            forKey:
                .enchantment
        )


        try container.encode(
            craftCost,
            forKey:
                .craftCost
        )


        try container.encode(
            salePrice,
            forKey:
                .salePrice
        )


        try container.encodeIfPresent(
            saleCityID,
            forKey:
                .saleCityID
        )


        try container.encodeIfPresent(
            salePriceHistoryDays,
            forKey:
                .salePriceHistoryDays
        )


        try container.encode(
            salePrices,
            forKey:
                .salePrices
        )


        try container.encode(
            resourceReturnValue,
            forKey:
                .resourceReturnValue
        )


        try container.encode(
            profit,
            forKey:
                .profit
        )


        try container.encode(
            profitMargin,
            forKey:
                .profitMargin
        )


        try container.encode(
            liquidity.liquidityLevel,
            forKey:
                .liquidityLevel
        )


        try container.encodeIfPresent(
            liquidity.liquidityHistoryDays,
            forKey:
                .liquidityHistoryDays
        )
    }
}


// MARK: - Sale City Price

struct OpportunitySaleCityPrice:
    Codable {

    let cityID:
        Int

    let price:
        Int


    enum CodingKeys:
        String,
        CodingKey {

        case cityID =
            "city_id"

        case price
    }
}


// MARK: - Liquidity

struct OpportunityLiquidity:
    Codable {

    let liquidityLevel:
        OpportunityLiquidityLevel

    let liquidityHistoryDays:
        Int?
}


enum OpportunityLiquidityLevel:
    String,
    Codable {

    case unknown =
        "UNKNOWN"

    case veryLow =
        "VERY_LOW"

    case low =
        "LOW"

    case normal =
        "NORMAL"

    case high =
        "HIGH"

    case veryHigh =
        "VERY_HIGH"


    var titleKey:
        LocalizedStringKey {

        switch self {

        case .unknown:
            return "Unknown"

        case .veryLow:
            return "Very Low"

        case .low:
            return "Low"

        case .normal:
            return "Normal"

        case .high:
            return "High"

        case .veryHigh:
            return "Very High"
        }
    }
}
