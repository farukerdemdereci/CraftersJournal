//
//  SupabaseMarketHistoryService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation
import Supabase

final class SupabaseMarketHistoryService: MarketHistoryServiceProtocol {

    // MARK: - Constants

    private let pageSize = 1000


    // MARK: - Public Methods

    func fetchVersion(
        server: AlbionServer
    ) async throws -> String {

        let params = ServerParams(
            p_server: server.rawValue
        )

        let version: String =
            try await SupabaseConfig.client
                .rpc(
                    "get_market_history_version",
                    params: params
                )
                .execute()
                .value

        return version
    }


    func fetchHistories(
        server: AlbionServer
    ) async throws -> [MarketHistory] {

        let params = ServerParams(
            p_server: server.rawValue
        )

        var histories: [MarketHistory] = []

        var from = 0


        while true {

            let to =
                from
                + pageSize
                - 1


            let page: [MarketHistory] =
                try await SupabaseConfig.client
                    .rpc(
                        "get_market_history",
                        params: params
                    )
                    .range(
                        from: from,
                        to: to
                    )
                    .execute()
                    .value


            print(
                "MARKET HISTORY PAGE:",
                from,
                "-",
                to,
                "COUNT:",
                page.count
            )


            histories.append(
                contentsOf: page
            )


            if page.count < pageSize {
                break
            }


            from +=
                pageSize
        }


        return histories
    }


    // MARK: - Request Models

    private struct ServerParams: Encodable {
        let p_server: String
    }
}
