//
//  OpportunityCacheService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.12.2026.
//

import Foundation

// MARK: - Cache Entry

struct OpportunityCacheEntry {

    let generatedAt: String
    let rowCount: Int
    let opportunities: [Opportunity]
    let itemUniqueNamesByID: [String: String]
}

// MARK: - Sale Snapshot

struct OpportunitySaleSnapshot: Sendable {

    let salePrice: Double
    let saleCityID: Int?
    let salePriceHistoryDays: Int?
    let salePrices: [OpportunitySaleCityPrice]
}

// MARK: - Cache Service

actor OpportunityCacheService: OpportunityCacheServiceProtocol {

    // MARK: - Constants

    private let schemaVersion = 2

    // MARK: - Memory Cache

    private var memoryEntries: [String: OpportunityCacheEntry] = [:]

    // MARK: - Load

    func load(
        server: AlbionServer
    ) -> OpportunityCacheEntry? {

        let key = server.rawValue

        if let entry = memoryEntries[key] {

            #if DEBUG
            print("OPPORTUNITY MEMORY CACHE HIT:", entry.rowCount)
            print("OPPORTUNITY LOCAL VERSION:", entry.generatedAt)
            #endif

            return entry
        }

        guard let fileURL = try? cacheURL(server: server),
              FileManager.default.fileExists(atPath: fileURL.path) else {

            #if DEBUG
            print("OPPORTUNITY LOCAL CACHE MISS")
            #endif

            return nil
        }

        do {
            let data = try Data(contentsOf: fileURL)

            let payload = try JSONDecoder().decode(
                OpportunityCachePayload.self,
                from: data
            )

            guard payload.schemaVersion == schemaVersion else {

                try? FileManager.default.removeItem(at: fileURL)

                #if DEBUG
                print("OPPORTUNITY CACHE SCHEMA CHANGED")
                #endif

                return nil
            }

            guard payload.rowCount == payload.opportunities.count else {

                try? FileManager.default.removeItem(at: fileURL)

                #if DEBUG
                print("OPPORTUNITY CACHE INVALID ROW COUNT")
                #endif

                return nil
            }

            let entry = OpportunityCacheEntry(
                generatedAt: payload.generatedAt,
                rowCount: payload.rowCount,
                opportunities: payload.opportunities,
                itemUniqueNamesByID: payload.itemUniqueNamesByID
            )

            memoryEntries[key] = entry

            #if DEBUG
            print("OPPORTUNITY DISK CACHE HIT:", entry.rowCount)
            print("OPPORTUNITY LOCAL VERSION:", entry.generatedAt)
            #endif

            return entry

        } catch {
            try? FileManager.default.removeItem(at: fileURL)

            #if DEBUG
            print(
                "OPPORTUNITY LOCAL CACHE ERROR:",
                error.localizedDescription
            )
            #endif

            return nil
        }
    }

    // MARK: - Save

    func save(
        generatedAt: String,
        rowCount: Int,
        opportunities: [Opportunity],
        itemUniqueNamesByID: [String: String],
        server: AlbionServer
    ) throws {

        let entry = OpportunityCacheEntry(
            generatedAt: generatedAt,
            rowCount: rowCount,
            opportunities: opportunities,
            itemUniqueNamesByID: itemUniqueNamesByID
        )

        memoryEntries[server.rawValue] = entry

        let payload = OpportunityCachePayload(
            schemaVersion: schemaVersion,
            generatedAt: generatedAt,
            rowCount: rowCount,
            opportunities: opportunities,
            itemUniqueNamesByID: itemUniqueNamesByID
        )

        let data = try JSONEncoder().encode(payload)
        let fileURL = try cacheURL(server: server)

        try createDirectoryIfNeeded(
            at: fileURL.deletingLastPathComponent()
        )

        try data.write(
            to: fileURL,
            options: .atomic
        )

        #if DEBUG
        print("OPPORTUNITY LOCAL CACHE SAVED:", opportunities.count)
        print("OPPORTUNITY LOCAL VERSION SAVED:", generatedAt)
        #endif
    }

    // MARK: - Sale Snapshot

    func saleSnapshot(
        server: AlbionServer,
        itemUniqueName: String
    ) -> OpportunitySaleSnapshot? {

        guard let entry = load(server: server) else {

            #if DEBUG
            print("OPPORTUNITY SALE CACHE MISS:", itemUniqueName)
            #endif

            return nil
        }

        guard let itemID = entry.itemUniqueNamesByID.first(
            where: { $0.value == itemUniqueName }
        )?.key else {

            #if DEBUG
            print("OPPORTUNITY SALE ITEM NOT FOUND:", itemUniqueName)
            #endif

            return nil
        }

        guard let opportunity = entry.opportunities.first(
            where: { $0.id == itemID }
        ) else {

            #if DEBUG
            print("OPPORTUNITY SALE DATA NOT FOUND:", itemUniqueName)
            #endif

            return nil
        }

        #if DEBUG
        print("OPPORTUNITY SALE CACHE HIT:", itemUniqueName)
        #endif

        return OpportunitySaleSnapshot(
            salePrice: opportunity.salePrice,
            saleCityID: opportunity.saleCityID,
            salePriceHistoryDays: opportunity.salePriceHistoryDays,
            salePrices: opportunity.salePrices
        )
    }

    // MARK: - Clear

    func clear(server: AlbionServer) {

        memoryEntries.removeValue(forKey: server.rawValue)

        guard let fileURL = try? cacheURL(server: server) else {
            return
        }

        try? FileManager.default.removeItem(at: fileURL)
    }

    // MARK: - File Management

    private func cacheURL(
        server: AlbionServer
    ) throws -> URL {

        guard let applicationSupport = FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        ).first else {
            throw CocoaError(.fileNoSuchFile)
        }

        return applicationSupport
            .appendingPathComponent(
                "OpportunityCache",
                isDirectory: true
            )
            .appendingPathComponent(
                "opportunities_\(server.rawValue.lowercased()).json"
            )
    }

    private func createDirectoryIfNeeded(
        at directory: URL
    ) throws {

        try FileManager.default.createDirectory(
            at: directory,
            withIntermediateDirectories: true
        )
    }
}

// MARK: - Cache Payload

private struct OpportunityCachePayload: Codable {

    let schemaVersion: Int
    let generatedAt: String
    let rowCount: Int
    let opportunities: [Opportunity]
    let itemUniqueNamesByID: [String: String]
}
