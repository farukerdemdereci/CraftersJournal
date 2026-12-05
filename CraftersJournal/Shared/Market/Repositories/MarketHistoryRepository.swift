//
//  MarketHistoryRepository.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketHistoryRepository {

    // MARK: - Properties

    private let service: MarketHistoryServiceProtocol
    private let cacheService: MarketHistoryCacheService


    // MARK: - Init

    init(
        service: MarketHistoryServiceProtocol,
        cacheService: MarketHistoryCacheService
    ) {
        self.service = service
        self.cacheService = cacheService
    }


    // MARK: - Public Methods

    func getHistories(
        server: AlbionServer
    ) async throws -> [MarketHistory] {

        let totalStartTime = Date()

        let cachedData = cacheService.load(
            server: server
        )

        do {

            let versionStartTime = Date()

            let remoteVersion = try await service.fetchVersion(
                server: server
            )

            let versionDuration =
                Date().timeIntervalSince(
                    versionStartTime
                )

            print(
                "MARKET HISTORY REMOTE VERSION:",
                remoteVersion
            )

            print(
                "MARKET HISTORY VERSION DURATION:",
                String(
                    format: "%.2f",
                    versionDuration
                ),
                "seconds"
            )


            if let cachedData,
               cacheService.isValid(
                    cache: cachedData,
                    remoteVersion: remoteVersion
               ) {

                print(
                    "MARKET HISTORY CACHE HIT:",
                    cachedData.histories.count
                )

                return cachedData.histories
            }


            if cachedData != nil {

                print(
                    "MARKET HISTORY CACHE STALE"
                )

            } else {

                print(
                    "MARKET HISTORY CACHE EMPTY"
                )
            }


            print(
                "MARKET HISTORY NETWORK FETCH START"
            )


            let fetchStartTime = Date()

            let histories = try await service.fetchHistories(
                server: server
            )

            let fetchDuration =
                Date().timeIntervalSince(
                    fetchStartTime
                )


            print(
                "MARKET HISTORY RPC COUNT:",
                histories.count
            )

            print(
                "MARKET HISTORY FETCH DURATION:",
                String(
                    format: "%.2f",
                    fetchDuration
                ),
                "seconds"
            )


            // MARK: - Approximate Data Size

            if let encodedData = try? JSONEncoder().encode(
                histories
            ) {

                let megabytes =
                    Double(
                        encodedData.count
                    )
                    / 1024
                    / 1024

                print(
                    "MARKET HISTORY APPROX SIZE:",
                    String(
                        format: "%.2f",
                        megabytes
                    ),
                    "MB"
                )
            }


            // MARK: - Sample

            print(
                "========== MARKET HISTORY SAMPLE =========="
            )

            for history in histories.prefix(3) {

                print(
                    "ITEM:",
                    history.itemID
                )

                print(
                    "CATEGORY:",
                    history.category
                )

                print(
                    "HISTORY:",
                    history.history
                )

                print(
                    "PRICE COUNT:",
                    history.prices.count
                )

                print(
                    "PRICES:",
                    history.prices
                )

                print(
                    "LIQUIDITY:",
                    history.liquidity
                )

                print(
                    "------------------------------------------"
                )
            }


            let newCache = MarketHistoryCache(
                version: remoteVersion,
                histories: histories
            )

            try? cacheService.save(
                cache: newCache,
                server: server
            )


            let totalDuration =
                Date().timeIntervalSince(
                    totalStartTime
                )

            print(
                "MARKET HISTORY TOTAL DURATION:",
                String(
                    format: "%.2f",
                    totalDuration
                ),
                "seconds"
            )


            return histories

        } catch {

            if let cachedData {

                print(
                    "MARKET HISTORY STALE CACHE FALLBACK:",
                    cachedData.histories.count
                )

                return cachedData.histories
            }

            throw error
        }
    }
}
