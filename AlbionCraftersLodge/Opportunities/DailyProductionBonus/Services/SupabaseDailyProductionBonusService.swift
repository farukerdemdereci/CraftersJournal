//
//  DailyProductionBonusService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.10.2026.
//

import Foundation
import Supabase


// MARK: - Session Cache

private actor DailyProductionBonusSessionCache {

    static let shared =
        DailyProductionBonusSessionCache()


    private struct CacheEntry {

        let cachedAt: Date

        let bonuses:
            [DailyProductionBonus]
    }


    private let cacheDuration:
        TimeInterval = 15 * 60


    private var entriesByServer:
        [String: CacheEntry] = [:]


    func bonuses(
        for server: String
    ) -> [DailyProductionBonus]? {

        guard
            let entry =
                entriesByServer[
                    server
                ]
        else {
            return nil
        }


        let age =
            Date()
                .timeIntervalSince(
                    entry.cachedAt
                )


        guard
            age <
                cacheDuration
        else {

            entriesByServer[
                server
            ] = nil

            return nil
        }


        return entry.bonuses
    }


    func store(
        _ bonuses:
            [DailyProductionBonus],

        for server: String
    ) {

        entriesByServer[
            server
        ] = CacheEntry(
            cachedAt:
                Date(),

            bonuses:
                bonuses
        )
    }
}


// MARK: - Service

final class SupabaseDailyProductionBonusService:
    DailyProductionBonusServiceProtocol {

    // MARK: - Dependencies

    private let cache =
        DailyProductionBonusSessionCache.shared


    // MARK: - Public Methods

    func fetchDailyProductionBonuses(
        server: AlbionServer
    ) async throws -> [DailyProductionBonus] {

        let serverName =
            server.rawValue


        // MARK: - Session Cache

        if let cachedBonuses =
            await cache.bonuses(
                for:
                    serverName
            ) {

            print(
                "DAILY PRODUCTION BONUS SESSION CACHE HIT:",
                serverName,
                cachedBonuses.count
            )

            return cachedBonuses
        }


        print(
            "DAILY PRODUCTION BONUS SESSION CACHE MISS:",
            serverName
        )


        // MARK: - Database

        let rows:
            [DailyProductionBonusRow] =
            try await SupabaseConfig.client
                .from(
                    "daily_production_bonuses"
                )
                .select(
                    """
                    unique_name,
                    percent,
                    updated_at
                    """
                )
                .eq(
                    "server",
                    value:
                        serverName
                )
                .order(
                    "unique_name",
                    ascending:
                        true
                )
                .execute()
                .value


        print(
            "DAILY PRODUCTION BONUS DB COUNT:",
            serverName,
            rows.count
        )


        print(
            "DAILY PRODUCTION BONUS RAW ROWS:",
            serverName,
            rows.map {
                "\($0.uniqueName) = \($0.percent)"
            }
        )


        // MARK: - Mapping

        let bonuses =
            rows.map { row in

                DailyProductionBonusMapper.map(
                    uniqueName:
                        row.uniqueName,

                    percent:
                        row.percent
                )
            }


        // MARK: - Cache

        await cache.store(
            bonuses,
            for:
                serverName
        )


        print(
            "DAILY PRODUCTION BONUS SESSION CACHE SAVED:",
            serverName,
            bonuses.count
        )


        return bonuses
    }


    // MARK: - Database Row

    private struct DailyProductionBonusRow:
        Decodable {

        let uniqueName: String

        let percent: Int

        let updatedAt: String


        enum CodingKeys:
            String,
            CodingKey {

            case uniqueName =
                "unique_name"

            case percent

            case updatedAt =
                "updated_at"
        }
    }
}
