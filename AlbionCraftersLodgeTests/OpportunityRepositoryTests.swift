//
//  OpportunityRepositoryTests.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
import Testing
@testable import AlbionCraftersLodge

@MainActor
struct OpportunityRepositoryTests {

    // MARK: - Cache Hit

    @Test
    func getOpportunities_whenCacheIsUpToDate_shouldReturnCache() async throws {

        let (repository, service, cache) = makeRepository(
            cacheEntry: makeCacheEntry()
        )

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.count == 1)
        #expect(result.opportunities.first?.id == "1")
        #expect(service.versionFetchCallCount == 1)
        #expect(service.dataFetchCallCount == 0)

        let saveCount = await cache.saveCallCount
        #expect(saveCount == 0)
    }

    // MARK: - Cache Miss

    @Test
    func getOpportunities_whenCacheIsMissing_shouldFetchAndSave() async throws {

        let (repository, service, cache) = makeRepository()

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.count == 1)
        #expect(result.opportunities.first?.id == "2")
        #expect(service.dataFetchCallCount == 1)

        let saveCount = await cache.saveCallCount
        let savedEntry = await cache.load(server: .europe)

        #expect(saveCount == 1)
        #expect(savedEntry?.generatedAt == "version-1")
        #expect(savedEntry?.rowCount == 1)
        #expect(savedEntry?.opportunities.first?.id == "2")
        #expect(savedEntry?.itemUniqueNamesByID == result.itemUniqueNamesByID)
    }

    // MARK: - Cache Refresh

    @Test
    func getOpportunities_whenCacheIsOutdated_shouldRefresh() async throws {

        let (repository, service, cache) = makeRepository(
            versionResult: .success("version-2"),
            cacheEntry: makeCacheEntry()
        )

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.first?.id == "2")
        #expect(service.dataFetchCallCount == 1)

        let savedEntry = await cache.load(server: .europe)

        #expect(savedEntry?.generatedAt == "version-2")
        #expect(savedEntry?.opportunities.first?.id == "2")
    }

    @Test
    func getOpportunities_whenCacheRowCountIsInvalid_shouldRefresh() async throws {

        let (repository, service, cache) = makeRepository(
            cacheEntry: makeCacheEntry(rowCount: 5)
        )

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.first?.id == "2")
        #expect(service.dataFetchCallCount == 1)

        let savedEntry = await cache.load(server: .europe)

        #expect(savedEntry?.rowCount == 1)
    }

    // MARK: - Version Fetch Failure

    @Test
    func getOpportunities_whenVersionFetchFails_shouldReturnCache() async throws {

        let (repository, service, cache) = makeRepository(
            versionResult: .failure(
                URLError(.notConnectedToInternet)
            ),
            cacheEntry: makeCacheEntry()
        )

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.first?.id == "1")
        #expect(service.dataFetchCallCount == 0)

        let saveCount = await cache.saveCallCount
        #expect(saveCount == 0)
    }

    @Test
    func getOpportunities_whenVersionFetchFailsWithoutCache_shouldThrow() async {

        let (repository, _, _) = makeRepository(
            versionResult: .failure(
                URLError(.notConnectedToInternet)
            )
        )

        await #expect(throws: URLError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }
    }

    // MARK: - Refresh Failure

    @Test
    func getOpportunities_whenRefreshFails_shouldReturnOldCache() async throws {

        let (repository, service, cache) = makeRepository(
            versionResult: .success("version-2"),
            dataResult: .failure(
                URLError(.timedOut)
            ),
            cacheEntry: makeCacheEntry()
        )

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.first?.id == "1")
        #expect(service.dataFetchCallCount == 1)

        let saveCount = await cache.saveCallCount
        #expect(saveCount == 0)
    }

    @Test
    func getOpportunities_whenRefreshFailsWithoutCache_shouldThrow() async {

        let (repository, _, _) = makeRepository(
            dataResult: .failure(
                URLError(.timedOut)
            )
        )

        await #expect(throws: URLError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }
    }

    // MARK: - Empty Remote Data

    @Test
    func getOpportunities_whenRemoteDataIsEmpty_shouldThrow() async {

        let (repository, _, cache) = makeRepository(
            dataResult: .success(
                OpportunityRemoteData(
                    opportunities: [],
                    itemUniqueNamesByID: [:]
                )
            )
        )

        await #expect(throws: OpportunityRepositoryError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }

        let saveCount = await cache.saveCallCount

        #expect(saveCount == 0)
    }

    @Test
    func getOpportunities_whenRemoteVersionIsNil_shouldThrow() async {

        let (repository, service, _) = makeRepository(
            versionResult: .success(nil)
        )

        await #expect(throws: OpportunityRepositoryError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }

        #expect(service.dataFetchCallCount == 0)
    }

    // MARK: - Helpers

    private func makeRepository(
        versionResult: Result<String?, Error> = .success("version-1"),
        dataResult: Result<OpportunityRemoteData, Error>? = nil,
        cacheEntry: OpportunityCacheEntry? = nil
    ) -> (
        OpportunityRepository,
        MockOpportunityService,
        MockOpportunityCacheService
    ) {

        let service = MockOpportunityService(
            versionResult: versionResult,
            dataResult: dataResult ?? .success(makeRemoteData())
        )

        let cache = MockOpportunityCacheService(
            entry: cacheEntry
        )

        let repository = OpportunityRepository(
            service: service,
            cacheService: cache
        )

        return (repository, service, cache)
    }

    private func makeCacheEntry(
        generatedAt: String = "version-1",
        rowCount: Int = 1
    ) -> OpportunityCacheEntry {

        OpportunityCacheEntry(
            generatedAt: generatedAt,
            rowCount: rowCount,
            opportunities: [
                makeOpportunity(id: "1")
            ],
            itemUniqueNamesByID: [
                "1": "T4_MAIN_SWORD"
            ]
        )
    }

    private func makeRemoteData() -> OpportunityRemoteData {

        OpportunityRemoteData(
            opportunities: [
                makeOpportunity(id: "2")
            ],
            itemUniqueNamesByID: [
                "2": "T4_MAIN_AXE"
            ]
        )
    }

    private func makeOpportunity(
        id: String
    ) -> Opportunity {

        Opportunity(
            id: id,
            displayName: id == "1" ? "Broadsword" : "Battleaxe",
            tier: 4,
            enchantment: 0,
            craftCost: 10000,
            salePrice: 15000,
            saleCityID: 1,
            salePriceHistoryDays: 7,
            salePrices: [],
            resourceReturnValue: 2000,
            profit: 7000,
            profitMargin: 70,
            liquidity: OpportunityLiquidity(
                liquidityLevel: .high,
                liquidityHistoryDays: 7
            )
        )
    }
    
    
    // MARK: - Cancellation

    @Test
    func getOpportunities_whenVersionFetchIsCancelled_shouldThrow() async {

        let (repository, _, _) = makeRepository(
            versionResult: .failure(CancellationError()),
            cacheEntry: makeCacheEntry()
        )

        await #expect(throws: CancellationError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }
    }

    @Test
    func getOpportunities_whenRefreshIsCancelled_shouldThrow() async {

        let (repository, _, _) = makeRepository(
            versionResult: .success("version-2"),
            dataResult: .failure(CancellationError()),
            cacheEntry: makeCacheEntry()
        )

        await #expect(throws: CancellationError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }
    }

    // MARK: - Cache Save Failure

    @Test
    func getOpportunities_whenCacheSaveFails_shouldReturnRemoteData() async throws {

        let (repository, _, cache) = makeRepository()

        cache.saveError = CocoaError(.fileWriteNoPermission)

        let result = try await repository.getOpportunities(
            server: .europe
        )

        #expect(result.opportunities.count == 1)
        #expect(result.opportunities.first?.id == "2")
        #expect(cache.saveCallCount == 1)
    }

    // MARK: - Invalid Cache

    @Test
    func getOpportunities_whenCacheIsInvalidAndNetworkFails_shouldThrow() async {

        let (repository, _, _) = makeRepository(
            versionResult: .failure(
                URLError(.notConnectedToInternet)
            ),
            cacheEntry: makeCacheEntry(rowCount: 5)
        )

        await #expect(throws: URLError.self) {
            try await repository.getOpportunities(
                server: .europe
            )
        }
    }
}
