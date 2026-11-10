//
//  OpportunityRepository.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 17.10.2026.
//

import Foundation


struct OpportunityRepository {

    // MARK: - Dependencies

    private let service:
        SupabaseOpportunityService

    private let cacheService:
        OpportunityCacheService


    // MARK: - Init

    init(
        service: SupabaseOpportunityService,
        cacheService: OpportunityCacheService
    ) {

        self.service =
            service

        self.cacheService =
            cacheService
    }


    // MARK: - Public Methods

    func getOpportunities(
        server: AlbionServer
    ) async throws
        -> OpportunityRepositoryData {

        let localCache =
            cacheService.load(
                server:
                    server
            )


        // ---------------------------------------------
        // Remote generation version
        // ---------------------------------------------

        let remoteGeneratedAt:
            String


        do {

            guard
                let generatedAt =
                    try await service
                        .fetchGeneratedAt(
                            server:
                                server
                        )
            else {

                if let localCache {

                    print(
                        "OPPORTUNITY REMOTE VERSION MISSING - USING LOCAL CACHE"
                    )


                    return repositoryData(
                        from:
                            localCache
                    )
                }


                throw OpportunityRepositoryError
                    .remoteDataUnavailable
            }


            remoteGeneratedAt =
                generatedAt

        } catch {

            if let localCache {

                print(
                    "OPPORTUNITY VERSION FETCH FAILED - USING LOCAL CACHE"
                )


                return repositoryData(
                    from:
                        localCache
                )
            }


            throw error
        }


        print(
            "OPPORTUNITY REMOTE SERVER:",
            server.rawValue
        )


        print(
            "OPPORTUNITY REMOTE VERSION:",
            remoteGeneratedAt
        )


        // ---------------------------------------------
        // Local cache hâlâ güncel
        // ---------------------------------------------

        if let localCache,
           localCache.generatedAt ==
                remoteGeneratedAt,
           localCache.opportunities.count ==
                localCache.rowCount {

            print(
                "OPPORTUNITY CACHE VERSION MATCH:",
                server.rawValue
            )


            return repositoryData(
                from:
                    localCache
            )
        }


        // ---------------------------------------------
        // Backend değişmiş -> fresh fetch
        // ---------------------------------------------

        print(
            "OPPORTUNITY CACHE VERSION CHANGED:",
            server.rawValue
        )


        do {

            let remoteData =
                try await service
                    .fetchOpportunityData(
                        server:
                            server,

                        expectedGeneratedAt:
                            remoteGeneratedAt
                    )


            let opportunities =
                remoteData
                    .opportunities


            let itemUniqueNamesByID =
                remoteData
                    .itemUniqueNamesByID


            guard
                !opportunities.isEmpty
            else {

                throw OpportunityRepositoryError
                    .remoteDataUnavailable
            }


            // ---------------------------------------------
            // Yeni local cache
            // ---------------------------------------------

            try cacheService.save(
                generatedAt:
                    remoteGeneratedAt,

                rowCount:
                    opportunities.count,

                opportunities:
                    opportunities,

                itemUniqueNamesByID:
                    itemUniqueNamesByID,

                server:
                    server
            )


            return OpportunityRepositoryData(
                opportunities:
                    opportunities,

                itemUniqueNamesByID:
                    itemUniqueNamesByID
            )

        } catch {

            // Download sırasında generation değişmiş
            // veya network problemi olmuş olabilir.
            // Eski cache'i göstermek daha güvenli.

            if let localCache {

                print(
                    "OPPORTUNITY REFRESH FAILED - USING LOCAL CACHE:",
                    server.rawValue,
                    error.localizedDescription
                )


                return repositoryData(
                    from:
                        localCache
                )
            }


            throw error
        }
    }


    // MARK: - Private Methods

    private func repositoryData(
        from cache:
            OpportunityCacheEntry
    ) -> OpportunityRepositoryData {

        OpportunityRepositoryData(
            opportunities:
                cache.opportunities,

            itemUniqueNamesByID:
                cache.itemUniqueNamesByID
        )
    }
}


// MARK: - Repository Data

struct OpportunityRepositoryData {

    let opportunities:
        [Opportunity]

    let itemUniqueNamesByID:
        [String: String]
}


// MARK: - Errors

enum OpportunityRepositoryError:
    LocalizedError {

    case remoteDataUnavailable


    var errorDescription:
        String? {

        switch self {

        case .remoteDataUnavailable:

            return
                "Opportunity data is not available."
        }
    }
}
