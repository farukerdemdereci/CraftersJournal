//
//  MarketPriceCacheService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketPriceCacheService {

    // MARK: - Properties

    private static let lock = NSLock()

    private let fileManager = FileManager.default

    private let cacheDuration: TimeInterval = 5 * 60


    // MARK: - Public Methods

    func load(
        server: AlbionServer
    ) -> MarketPriceLastKnownCache? {
        Self.lock.lock()
        defer {
            Self.lock.unlock()
        }

        guard let fileURL = fileURL(
            server: server
        ),
        fileManager.fileExists(
            atPath: fileURL.path
        ) else {
            return nil
        }

        do {
            let data = try Data(
                contentsOf: fileURL
            )

            return try JSONDecoder().decode(
                MarketPriceLastKnownCache.self,
                from: data
            )

        } catch {
            try? fileManager.removeItem(
                at: fileURL
            )

            return nil
        }
    }

    func save(
        cache: MarketPriceLastKnownCache,
        server: AlbionServer
    ) throws {
        Self.lock.lock()
        defer {
            Self.lock.unlock()
        }

        guard let fileURL = fileURL(
            server: server
        ) else {
            return
        }

        let data = try JSONEncoder().encode(
            cache
        )

        try data.write(
            to: fileURL,
            options: .atomic
        )
    }

    func isValid(
        cache: MarketPriceLastKnownCache
    ) -> Bool {
        let cacheAge = Date().timeIntervalSince(
            cache.cachedAt
        )

        return cacheAge < cacheDuration
    }


    // MARK: - Private Methods

    private func fileURL(
        server: AlbionServer
    ) -> URL? {
        guard let cachesDirectory =
                fileManager.urls(
                    for: .cachesDirectory,
                    in: .userDomainMask
                ).first
        else {
            return nil
        }

        let fileName =
            "market_prices_\(server.rawValue.lowercased()).json"

        return cachesDirectory.appendingPathComponent(
            fileName
        )
    }
}
