//
//  MarketPriceRepositor.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketPriceRepository {

    // MARK: - Properties

    private let service: MarketPriceServiceProtocol
    private let cacheService: MarketPriceCacheService


    // MARK: - Init

    init(
        service: MarketPriceServiceProtocol,
        cacheService: MarketPriceCacheService
    ) {
        self.service = service
        self.cacheService = cacheService
    }


    // MARK: - Public Methods

    func getLastKnownPrices(
        server: AlbionServer
    ) async throws -> [MarketPriceLastKnown] {

        let cachedData = cacheService.load(
            server: server
        )

        if let cachedData,
           cacheService.isValid(
                cache: cachedData
           ) {

            return cachedData.prices
        }


        do {

            let prices =
                try await service.fetchLastKnownPrices(
                    server: server
                )

            let newCache =
                MarketPriceLastKnownCache(
                    cachedAt: Date(),
                    prices: prices
                )

            try? cacheService.save(
                cache: newCache,
                server: server
            )

            return prices

        } catch {

            if let cachedData {
                return cachedData.prices
            }

            throw error
        }
    }


    func getLowestResourcePrices(
        server: AlbionServer,
        itemIDs: [String]
    ) async throws -> [MarketPriceLastKnown] {

        try await service.fetchLowestResourcePrices(
            server: server,
            itemIDs: itemIDs
        )
    }
}
