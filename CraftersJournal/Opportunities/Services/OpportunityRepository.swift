//
//  OpportunityRepository.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 17.10.2026.
//

import Foundation

struct OpportunityRepository: OpportunityRepositoryProtocol {

    // MARK: - Dependencies

    private let service: OpportunityServiceProtocol
    private let cacheService: OpportunityCacheServiceProtocol

    // MARK: - Init

    init(
        service: OpportunityServiceProtocol,
        cacheService: OpportunityCacheServiceProtocol
    ) {
        self.service = service
        self.cacheService = cacheService
    }

    // MARK: - Public Methods

    func getOpportunities(
        server: AlbionServer
    ) async throws -> OpportunityRepositoryData {

        try Task.checkCancellation()

        let cachedEntry = await cacheService.load(server: server)

        let localCache = cachedEntry.flatMap { entry in
            entry.opportunities.count == entry.rowCount
                ? entry
                : nil
        }

        do {
            try Task.checkCancellation()

            guard let remoteGeneratedAt = try await service.fetchGeneratedAt(
                server: server
            ) else {
                throw OpportunityRepositoryError.remoteDataUnavailable
            }

            try Task.checkCancellation()

            // MARK: - Cache Hit

            if let localCache,
               localCache.generatedAt == remoteGeneratedAt {

                #if DEBUG
                print("OPPORTUNITY CACHE VERSION MATCH:", server.rawValue)
                #endif

                return repositoryData(from: localCache)
            }

            // MARK: - Remote Fetch

            let remoteData = try await service.fetchOpportunityData(
                server: server,
                expectedGeneratedAt: remoteGeneratedAt
            )

            try Task.checkCancellation()

            guard !remoteData.opportunities.isEmpty else {
                throw OpportunityRepositoryError.remoteDataUnavailable
            }

            // MARK: - Cache Save

            do {
                try await cacheService.save(
                    generatedAt: remoteGeneratedAt,
                    rowCount: remoteData.opportunities.count,
                    opportunities: remoteData.opportunities,
                    itemUniqueNamesByID: remoteData.itemUniqueNamesByID,
                    server: server
                )
            } catch {
                try Task.checkCancellation()

                if error is CancellationError {
                    throw error
                }

                #if DEBUG
                print("CACHE SAVE FAILED:", error.localizedDescription)
                #endif
            }

            try Task.checkCancellation()

            return OpportunityRepositoryData(
                opportunities: remoteData.opportunities,
                itemUniqueNamesByID: remoteData.itemUniqueNamesByID
            )

        } catch {
            try Task.checkCancellation()

            if error is CancellationError ||
                (error as? URLError)?.code == .cancelled {
                throw error
            }

            // MARK: - Offline Fallback

            if let localCache {
                #if DEBUG
                print("USING LOCAL CACHE:", error.localizedDescription)
                #endif

                return repositoryData(from: localCache)
            }

            throw error
        }
    }

    // MARK: - Private Methods

    private func repositoryData(
        from cache: OpportunityCacheEntry
    ) -> OpportunityRepositoryData {
        OpportunityRepositoryData(
            opportunities: cache.opportunities,
            itemUniqueNamesByID: cache.itemUniqueNamesByID
        )
    }
}

// MARK: - Repository Data

struct OpportunityRepositoryData {
    let opportunities: [Opportunity]
    let itemUniqueNamesByID: [String: String]
}

// MARK: - Errors

enum OpportunityRepositoryError: LocalizedError {

    case remoteDataUnavailable

    var errorDescription: String? {
        switch self {
        case .remoteDataUnavailable:
            return "Opportunity data is not available."
        }
    }
}
