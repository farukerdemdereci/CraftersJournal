//
//  MarketHistoryCacheService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.10.2026.
//

import Foundation

struct MarketHistoryCacheService {

    // MARK: - Properties

    private let fileManager = FileManager.default


    // MARK: - Public Methods

    func load(
        server: AlbionServer
    ) -> MarketHistoryCache? {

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
                MarketHistoryCache.self,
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
        cache: MarketHistoryCache,
        server: AlbionServer
    ) throws {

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
        cache: MarketHistoryCache,
        remoteVersion: String
    ) -> Bool {

        cache.version == remoteVersion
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
            "market_history_\(server.rawValue.lowercased()).json"

        return cachesDirectory.appendingPathComponent(
            fileName
        )
    }
}
