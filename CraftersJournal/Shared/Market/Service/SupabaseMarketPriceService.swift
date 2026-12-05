//
//  SupabaseMarketPriceService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation
import Supabase

final class SupabaseMarketPriceService: MarketPriceServiceProtocol {

    // MARK: - Properties

    private let pageSize = 1000


    // MARK: - Public Methods

    func fetchLastKnownPrices(
        server: AlbionServer
    ) async throws -> [MarketPriceLastKnown] {

        let params = ServerParams(
            p_server: server.rawValue
        )

        let prices: [MarketPriceLastKnown] =
            try await SupabaseConfig.client
                .rpc(
                    "get_market_prices_last_known",
                    params: params
                )
                .execute()
                .value

        return prices
    }


    func fetchLowestResourcePrices(
        server: AlbionServer,
        itemIDs: [String]
    ) async throws -> [MarketPriceLastKnown] {

        guard !itemIDs.isEmpty else {
            return []
        }

        let params = ResourcePriceParams(
            p_server: server.rawValue,
            p_item_ids: itemIDs
        )

        var prices: [MarketPriceLastKnown] = []

        var from = 0


        while true {

            let to =
                from
                + pageSize
                - 1

            let page: [MarketPriceLastKnown] =
                try await SupabaseConfig.client
                    .rpc(
                        "get_lowest_resource_prices",
                        params: params
                    )
                    .range(
                        from: from,
                        to: to
                    )
                    .execute()
                    .value


            print(
                "RESOURCE PRICE PAGE:",
                from,
                "-",
                to,
                "COUNT:",
                page.count
            )


            prices.append(
                contentsOf: page
            )


            if page.count < pageSize {
                break
            }

            from +=
                pageSize
        }


        return prices
    }


    // MARK: - Request Models

    private struct ServerParams: Encodable {
        let p_server: String
    }


    private struct ResourcePriceParams: Encodable {
        let p_server: String
        let p_item_ids: [String]
    }
}
