//
//  SupabaseMarketFlipService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 19.10.2026.
//

import Foundation
import Supabase


final class SupabaseMarketFlipService {

    // MARK: - Dependencies

    private let client: SupabaseClient


    // MARK: - Init

    init(
        client: SupabaseClient =
            SupabaseConfig.client
    ) {
        self.client = client
    }


    // MARK: - Public Methods

    func fetchMarketFlips(
        server: AlbionServer,
        sort: MarketFlipSort,
        limit: Int = 100,
        offset: Int = 0
    ) async throws -> [MarketFlip] {

        let safeLimit =
            max(
                1,
                limit
            )

        let safeOffset =
            max(
                0,
                offset
            )

        let from =
            safeOffset

        let to =
            safeOffset
            +
            safeLimit
            -
            1


        // MARK: - Market Flips

        let rows: [MarketFlipRow]


        switch sort {

        case .profit:

            rows =
                try await client
                    .from(
                        "market_flips"
                    )
                    .select(
                        """
                        item_id,
                        quality,
                        buy_city_id,
                        buy_price,
                        buy_price_updated_at,
                        sell_city_id,
                        sell_price,
                        sell_price_updated_at,
                        market_updated_at,
                        profit,
                        profit_margin,
                        calculated_at
                        """
                    )
                    .eq(
                        "server",
                        value:
                            server.rawValue
                    )
                    .eq(
                        "flip_type",
                        value:
                            "PROFIT"
                    )
                    .order(
                        "profit",
                        ascending:
                            false
                    )
                    .range(
                        from:
                            from,
                        to:
                            to
                    )
                    .execute()
                    .value


        case .recent:

            rows =
                try await client
                    .from(
                        "market_flips"
                    )
                    .select(
                        """
                        item_id,
                        quality,
                        buy_city_id,
                        buy_price,
                        buy_price_updated_at,
                        sell_city_id,
                        sell_price,
                        sell_price_updated_at,
                        market_updated_at,
                        profit,
                        profit_margin,
                        calculated_at
                        """
                    )
                    .eq(
                        "server",
                        value:
                            server.rawValue
                    )
                    .eq(
                        "flip_type",
                        value:
                            "RECENT"
                    )
                    .order(
                        "sell_price_updated_at",
                        ascending:
                            false
                    )
                    .range(
                        from:
                            from,
                        to:
                            to
                    )
                    .execute()
                    .value
        }


        print(
            "MARKET FLIP ROW COUNT:",
            server.rawValue,
            rows.count
        )


        guard
            !rows.isEmpty
        else {
            return []
        }


        // MARK: - Items

        let itemIDs =
            Array(
                Set(
                    rows.map {
                        $0.itemID
                    }
                )
            )


        let itemRows: [ItemRow] =
            try await client
                .from(
                    "items"
                )
                .select(
                    "id, unique_name"
                )
                .in(
                    "id",
                    values:
                        itemIDs
                )
                .execute()
                .value


        let uniqueNamesByID =
            Dictionary(
                uniqueKeysWithValues:
                    itemRows.map {
                        (
                            $0.id,
                            $0.uniqueName
                        )
                    }
            )


        print(
            "MARKET FLIP ITEM COUNT:",
            itemRows.count
        )


        // MARK: - Mapping

        var flips:
            [MarketFlip] = []


        for row in rows {

            guard
                let uniqueName =
                    uniqueNamesByID[
                        row.itemID
                    ]
            else {

                print(
                    "MARKET FLIP MISSING ITEM:",
                    row.itemID
                )

                continue
            }


            guard
                let buyPriceUpdatedAt =
                    parseDate(
                        row.buyPriceUpdatedAt
                    ),
                let sellPriceUpdatedAt =
                    parseDate(
                        row.sellPriceUpdatedAt
                    ),
                let marketUpdatedAt =
                    parseDate(
                        row.marketUpdatedAt
                    ),
                let calculatedAt =
                    parseDate(
                        row.calculatedAt
                    )
            else {

                print(
                    "MARKET FLIP INVALID DATE:",
                    row.itemID,
                    row.quality
                )

                continue
            }


            flips.append(
                MarketFlip(
                    itemID:
                        row.itemID,

                    uniqueName:
                        uniqueName,

                    quality:
                        row.quality,

                    buyCityID:
                        row.buyCityID,

                    buyPrice:
                        row.buyPrice,

                    buyPriceUpdatedAt:
                        buyPriceUpdatedAt,

                    sellCityID:
                        row.sellCityID,

                    sellPrice:
                        row.sellPrice,

                    sellPriceUpdatedAt:
                        sellPriceUpdatedAt,

                    marketUpdatedAt:
                        marketUpdatedAt,

                    profit:
                        row.profit,

                    profitMargin:
                        row.profitMargin,

                    calculatedAt:
                        calculatedAt
                )
            )
        }


        print(
            "MARKET FLIP MAPPED COUNT:",
            server.rawValue,
            flips.count
        )


        return flips
    }


    // MARK: - Date

    private func parseDate(
        _ value: String
    ) -> Date? {

        let formatter =
            ISO8601DateFormatter()


        formatter.formatOptions = [
            .withInternetDateTime,
            .withFractionalSeconds
        ]


        if let date =
            formatter.date(
                from:
                    value
            ) {

            return date
        }


        formatter.formatOptions = [
            .withInternetDateTime
        ]


        return formatter.date(
            from:
                value
        )
    }
}


// MARK: - Database Rows

private extension SupabaseMarketFlipService {

    struct MarketFlipRow:
        Decodable {

        let itemID: Int
        let quality: Int

        let buyCityID: Int
        let buyPrice: Int
        let buyPriceUpdatedAt: String

        let sellCityID: Int
        let sellPrice: Int
        let sellPriceUpdatedAt: String

        let marketUpdatedAt: String

        let profit: Int
        let profitMargin: Double

        let calculatedAt: String


        enum CodingKeys:
            String,
            CodingKey {

            case itemID =
                "item_id"

            case quality

            case buyCityID =
                "buy_city_id"

            case buyPrice =
                "buy_price"

            case buyPriceUpdatedAt =
                "buy_price_updated_at"

            case sellCityID =
                "sell_city_id"

            case sellPrice =
                "sell_price"

            case sellPriceUpdatedAt =
                "sell_price_updated_at"

            case marketUpdatedAt =
                "market_updated_at"

            case profit

            case profitMargin =
                "profit_margin"

            case calculatedAt =
                "calculated_at"
        }
    }


    struct ItemRow:
        Decodable {

        let id: Int
        let uniqueName: String


        enum CodingKeys:
            String,
            CodingKey {

            case id

            case uniqueName =
                "unique_name"
        }
    }
}
