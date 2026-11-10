//
//  CraftItemMarketDataCacheService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 18.10.2026.
//

import Foundation


actor CraftItemMarketDataCacheService {

    // MARK: - Shared

    static let shared = CraftItemMarketDataCacheService()

    // MARK: - Types

    private struct CacheEntry: Codable {

        let marketData: CachedMarketData
        let cachedAt: Date
    }

    private struct CachedMarketData: Codable {

        let resourcePrices:
            [String: Int]

        let resourceCities:
            [String: String]

        let salePrice:
            Int?

        let saleCity:
            String?

        let salePrices:
            [CachedSaleCityPrice]

        let salePriceHistoryDays:
            Int?
    }


    private struct CachedSaleCityPrice: Codable {

        let city: String
        let price: Int
    }


    // MARK: - Properties

    private let cacheDuration: TimeInterval
    private let storageKey = "craft_item_market_data_cache"
    private var entries: [String: CacheEntry] = [:]
    private var hasLoadedStorage = false


    // MARK: - Init

    init(cacheDuration: TimeInterval = 60 * 60) {
        self.cacheDuration = cacheDuration
    }


    // MARK: - Public Methods

    func marketData(
        server: String,
        itemUniqueName: String
    ) -> CraftItemMarketData? {

        loadStorageIfNeeded()

        let key =
            makeKey(
                server:
                    server,

                itemUniqueName:
                    itemUniqueName
            )

        print(
            "CRAFT CACHE LOOKUP:",
            itemUniqueName,
            "ENTRY COUNT:",
            entries.count
        )

        guard let entry = entries[key]  else {
            return nil
        }

        let age =
            Date()
                .timeIntervalSince(
                    entry.cachedAt
                )

        print(
            "CRAFT CACHE AGE:",
            Int(age),
            "SECONDS"
        )

        guard
            age <
                cacheDuration
        else {

            entries.removeValue(
                forKey:
                    key
            )


            persistStorage()


            print(
                "CRAFT CACHE EXPIRED:",
                itemUniqueName
            )


            return nil
        }


        return makeMarketData(
            from:
                entry.marketData
        )
    }


    func save(
        _ marketData:
            CraftItemMarketData,

        server: String,
        itemUniqueName: String
    ) {

        loadStorageIfNeeded()


        let key =
            makeKey(
                server:
                    server,

                itemUniqueName:
                    itemUniqueName
            )


        entries[key] =
            CacheEntry(
                marketData:
                    makeCachedMarketData(
                        from:
                            marketData
                    ),

                cachedAt:
                    Date()
            )


        persistStorage()


        print(
            "CRAFT CACHE ENTRY COUNT AFTER SAVE:",
            entries.count
        )
    }


    func clear() {

        entries.removeAll()

        hasLoadedStorage =
            true


        UserDefaults.standard.removeObject(
            forKey:
                storageKey
        )
    }


    // MARK: - Storage

    private func loadStorageIfNeeded() {

        guard
            !hasLoadedStorage
        else {

            return
        }


        hasLoadedStorage =
            true


        guard
            let data =
                UserDefaults.standard.data(
                    forKey:
                        storageKey
                )
        else {

            return
        }


        do {

            entries =
                try JSONDecoder()
                    .decode(
                        [String: CacheEntry].self,
                        from:
                            data
                    )


            removeExpiredEntries()


            print(
                "CRAFT CACHE RESTORED:",
                entries.count
            )

        } catch {

            entries =
                [:]


            UserDefaults.standard.removeObject(
                forKey:
                    storageKey
            )


            print(
                "CRAFT CACHE RESTORE ERROR:",
                error.localizedDescription
            )
        }
    }


    private func persistStorage() {

        do {

            let data =
                try JSONEncoder()
                    .encode(
                        entries
                    )


            UserDefaults.standard.set(
                data,
                forKey:
                    storageKey
            )

        } catch {

            print(
                "CRAFT CACHE SAVE ERROR:",
                error.localizedDescription
            )
        }
    }


    private func removeExpiredEntries() {

        let now =
            Date()


        entries =
            entries.filter {
                now.timeIntervalSince(
                    $0.value.cachedAt
                ) < cacheDuration
            }


        persistStorage()
    }


    // MARK: - Mapping

    private func makeCachedMarketData(
        from marketData:
            CraftItemMarketData
    ) -> CachedMarketData {

        CachedMarketData(
            resourcePrices:
                marketData
                    .resourcePrices
                    .compactMapValues {
                        $0
                    },

            resourceCities:
                marketData
                    .resourceCities
                    .compactMapValues {
                        $0
                    },

            salePrice:
                marketData.salePrice,

            saleCity:
                marketData.saleCity,

            salePrices:
                marketData.salePrices.map {
                    CachedSaleCityPrice(
                        city:
                            $0.city,

                        price:
                            $0.price
                    )
                },

            salePriceHistoryDays:
                marketData.salePriceHistoryDays
        )
    }


    private func makeMarketData(
        from cached:
            CachedMarketData
    ) -> CraftItemMarketData {

        CraftItemMarketData(
            resourcePrices:
                cached.resourcePrices
                    .mapValues {
                        Optional($0)
                    },

            resourceCities:
                cached.resourceCities
                    .mapValues {
                        Optional($0)
                    },

            salePrice:
                cached.salePrice,

            saleCity:
                cached.saleCity,

            salePrices:
                cached.salePrices.map {
                    SaleCityPrice(
                        city:
                            $0.city,

                        price:
                            $0.price
                    )
                },

            salePriceHistoryDays:
                cached.salePriceHistoryDays
        )
    }


    // MARK: - Key

    private func makeKey(
        server: String,
        itemUniqueName: String
    ) -> String {

        "\(server)|\(itemUniqueName)"
    }
}
