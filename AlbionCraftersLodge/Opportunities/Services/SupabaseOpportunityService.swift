//
//  OpportunityOpportunityService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
import Supabase

final class SupabaseOpportunityService: OpportunityServiceProtocol {

    // MARK: - Constants

    private let pageSize = 1000

    // MARK: - Version

    func fetchGeneratedAt(
        server: AlbionServer
    ) async throws -> String? {

        try Task.checkCancellation()

        let rows: [OpportunityVersionRow] = try await SupabaseConfig.client
            .from("opportunities")
            .select("generated_at")
            .eq("server", value: server.rawValue)
            .order("generated_at", ascending: false)
            .limit(1)
            .execute()
            .value

        try Task.checkCancellation()

        return rows.first?.generatedAt
    }

    // MARK: - Opportunities

    func fetchOpportunityData(
        server: AlbionServer,
        expectedGeneratedAt: String
    ) async throws -> OpportunityRemoteData {

        var opportunities: [Opportunity] = []
        var itemUniqueNamesByID: [String: String] = [:]

        var from = 0

        while true {

            try Task.checkCancellation()

            let to = from + pageSize - 1

            let rows: [OpportunityRow] = try await SupabaseConfig.client
                .from("opportunities")
                .select(
                    """
                    item_id,
                    unique_name,
                    display_name,
                    tier,
                    enchantment,
                    craft_cost,
                    sale_price,
                    sale_city_id,
                    sale_price_history_days,
                    sale_prices,
                    resource_return_value,
                    profit,
                    profit_margin,
                    liquidity_level,
                    liquidity_history_days,
                    generated_at
                    """
                )
                .eq("server", value: server.rawValue)
                .order("profit", ascending: false)
                .order("item_id", ascending: true)
                .range(from: from, to: to)
                .execute()
                .value

            try Task.checkCancellation()

            #if DEBUG
            print(
                "OPPORTUNITY PAGE:",
                server.rawValue,
                from, "-", to,
                "COUNT:", rows.count
            )
            #endif

            for row in rows {

                guard row.generatedAt == expectedGeneratedAt else {
                    throw OpportunityServiceError.generationChanged
                }

                let opportunity = makeOpportunity(from: row)

                opportunities.append(opportunity)
                itemUniqueNamesByID[opportunity.id] = row.uniqueName
            }

            if rows.count < pageSize {
                break
            }

            from += pageSize
        }

        try Task.checkCancellation()

        #if DEBUG
        print("OPPORTUNITY FETCH COUNT:", opportunities.count)
        print("OPPORTUNITY ITEM MAPPING COUNT:", itemUniqueNamesByID.count)
        #endif

        return OpportunityRemoteData(
            opportunities: opportunities,
            itemUniqueNamesByID: itemUniqueNamesByID
        )
    }

    // MARK: - Mapping

    private func makeOpportunity(
        from row: OpportunityRow
    ) -> Opportunity {

        Opportunity(
            id: String(row.itemID),
            displayName: row.displayName,
            tier: row.tier,
            enchantment: row.enchantment,
            craftCost: Double(row.craftCost),
            salePrice: Double(row.salePrice),
            saleCityID: row.saleCityID,
            salePriceHistoryDays: row.salePriceHistoryDays,
            salePrices: row.salePrices,
            resourceReturnValue: Double(row.resourceReturnValue),
            profit: Double(row.profit),
            profitMargin: row.profitMargin,
            liquidity: OpportunityLiquidity(
                liquidityLevel: row.liquidityLevel,
                liquidityHistoryDays: row.liquidityHistoryDays
            )
        )
    }
}

// MARK: - Remote Data

struct OpportunityRemoteData {

    let opportunities: [Opportunity]
    let itemUniqueNamesByID: [String: String]
}

// MARK: - Errors

enum OpportunityServiceError: LocalizedError {

    case generationChanged

    var errorDescription: String? {
        switch self {
        case .generationChanged:
            return "Opportunity generation changed while data was being downloaded."
        }
    }
}

// MARK: - Database Models

private struct OpportunityVersionRow: Decodable {

    let generatedAt: String

    enum CodingKeys: String, CodingKey {
        case generatedAt = "generated_at"
    }
}

private struct OpportunityRow: Decodable {

    let itemID: Int64
    let uniqueName: String
    let displayName: String
    let tier: Int
    let enchantment: Int
    let craftCost: Int64
    let salePrice: Int64
    let saleCityID: Int
    let salePriceHistoryDays: Int
    let salePrices: [OpportunitySaleCityPrice]
    let resourceReturnValue: Int64
    let profit: Int64
    let profitMargin: Double
    let liquidityLevel: OpportunityLiquidityLevel
    let liquidityHistoryDays: Int?
    let generatedAt: String

    enum CodingKeys: String, CodingKey {
        case itemID = "item_id"
        case uniqueName = "unique_name"
        case displayName = "display_name"
        case tier
        case enchantment
        case craftCost = "craft_cost"
        case salePrice = "sale_price"
        case saleCityID = "sale_city_id"
        case salePriceHistoryDays = "sale_price_history_days"
        case salePrices = "sale_prices"
        case resourceReturnValue = "resource_return_value"
        case profit
        case profitMargin = "profit_margin"
        case liquidityLevel = "liquidity_level"
        case liquidityHistoryDays = "liquidity_history_days"
        case generatedAt = "generated_at"
    }
}
