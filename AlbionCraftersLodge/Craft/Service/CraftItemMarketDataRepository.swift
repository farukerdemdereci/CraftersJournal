//
//  CraftItemMarketDataRepository.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation


protocol CraftItemMarketDataRepositoryProtocol {

    func fetchMarketData(
        server: String,
        itemUniqueName: String,
        resourceUniqueNames: [String]
    ) async throws -> CraftItemMarketData
}


final class CraftItemMarketDataRepository:
    CraftItemMarketDataRepositoryProtocol {

    // MARK: - Shared

    static let shared =
        CraftItemMarketDataRepository()


    // MARK: - Dependencies

    private let cacheService:
        CraftItemMarketDataCacheService

    private let supabaseService:
        SupabaseCraftItemMarketDataService


    // MARK: - Init

    init(
        cacheService:
            CraftItemMarketDataCacheService =
                .shared,

        supabaseService:
            SupabaseCraftItemMarketDataService =
                SupabaseCraftItemMarketDataService(
                    client:
                        SupabaseConfig.client
                )
    ) {

        self.cacheService =
            cacheService

        self.supabaseService =
            supabaseService
    }


    // MARK: - Public Methods

    func fetchMarketData(
        server: String,
        itemUniqueName: String,
        resourceUniqueNames: [String]
    ) async throws -> CraftItemMarketData {

        if let cachedMarketData =
            await cacheService.marketData(
                server:
                    server,

                itemUniqueName:
                    itemUniqueName
            )
        {

            print(
                "CRAFT MARKET CACHE HIT:",
                itemUniqueName
            )

            return cachedMarketData
        }


        print(
            "CRAFT MARKET CACHE MISS:",
            itemUniqueName
        )


        let marketData =
            try await supabaseService.fetchMarketData(
                server:
                    server,

                itemUniqueName:
                    itemUniqueName,

                resourceUniqueNames:
                    resourceUniqueNames
            )


        await cacheService.save(
            marketData,

            server:
                server,

            itemUniqueName:
                itemUniqueName
        )


        print(
            "CRAFT MARKET CACHE SAVED:",
            itemUniqueName
        )


        return marketData
    }
}
