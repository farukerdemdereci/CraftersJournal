//
//  OpportunitiesViewModelTests.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
import Testing
@testable import AlbionCraftersLodge

@MainActor
struct OpportunitiesViewModelTests {

    // MARK: - Initial State

    @Test
    func initialState_shouldBeIdle() {
        let viewModel = makeViewModel()

        #expect(viewModel.viewState == .idle)
        #expect(viewModel.dailyProductionBonusState == .idle)
    }

    @Test
    func initialCollections_shouldBeEmpty() {
        let viewModel = makeViewModel()

        #expect(viewModel.opportunities.isEmpty)
        #expect(viewModel.variants.isEmpty)
        #expect(viewModel.selectedCategories.isEmpty)
        #expect(viewModel.dailyProductionBonuses.isEmpty)
    }

    @Test
    func initialCategories_shouldNotBeEmpty() {
        let viewModel = makeViewModel()

        #expect(!viewModel.allCategories.isEmpty)
    }

    // MARK: - Error Handling

    @Test
    func loadOpportunities_whenItemListFails_shouldSetErrorState() async {
        let viewModel = makeViewModel(
            itemListResult: .failure(URLError(.unknown))
        )

        await viewModel.loadOpportunities()

        if case .error = viewModel.viewState {
            #expect(viewModel.opportunities.isEmpty)
            #expect(viewModel.variants.isEmpty)
        } else {
            Issue.record("Expected error state")
        }
    }

    @Test
    func loadOpportunities_whenRepositoryFails_shouldSetErrorState() async {
        let viewModel = makeViewModel(
            repositoryResult: .failure(
                URLError(.notConnectedToInternet)
            )
        )

        await viewModel.loadOpportunities()

        if case .error = viewModel.viewState {
            #expect(viewModel.opportunities.isEmpty)
        } else {
            Issue.record("Expected error state")
        }
    }

    // MARK: - Category Selection

    @Test
    func toggleCategory_whenNotSelected_shouldSelectCategory() throws {
        let viewModel = makeViewModel()
        let category = try #require(viewModel.allCategories.first)

        viewModel.toggleCategory(category)

        #expect(viewModel.selectedCategories.contains(category))
    }

    @Test
    func toggleCategory_whenAlreadySelected_shouldRemoveCategory() throws {
        let viewModel = makeViewModel()
        let category = try #require(viewModel.allCategories.first)

        viewModel.toggleCategory(category)
        viewModel.toggleCategory(category)

        #expect(viewModel.selectedCategories.isEmpty)
    }

    @Test
    func toggleCategory_shouldAllowMultipleSelections() throws {
        let viewModel = makeViewModel()
        let categories = Array(viewModel.allCategories.prefix(2))

        try #require(categories.count == 2)

        viewModel.toggleCategory(categories[0])
        viewModel.toggleCategory(categories[1])

        #expect(viewModel.selectedCategories.count == 2)
    }

    @Test
    func clearCategories_shouldRemoveAllSelections() {
        let viewModel = makeViewModel()

        for category in viewModel.allCategories {
            viewModel.toggleCategory(category)
        }

        viewModel.clearCategories()

        #expect(viewModel.selectedCategories.isEmpty)
    }

    // MARK: - Daily Production Bonuses

    @Test
    func loadDailyProductionBonuses_whenSuccess_shouldSetLoadedState() async {
        let viewModel = makeViewModel(
            bonusResult: .success([])
        )

        await viewModel.loadDailyProductionBonuses()

        #expect(viewModel.dailyProductionBonusState == .loaded)
        #expect(viewModel.dailyProductionBonuses.isEmpty)
    }

    @Test
    func loadDailyProductionBonuses_whenFails_shouldSetErrorState() async {
        let viewModel = makeViewModel(
            bonusResult: .failure(
                URLError(.notConnectedToInternet)
            )
        )

        await viewModel.loadDailyProductionBonuses()

        if case .error = viewModel.dailyProductionBonusState {
            #expect(viewModel.dailyProductionBonuses.isEmpty)
        } else {
            Issue.record("Expected error state")
        }
    }

    @Test
    func loadDailyProductionBonuses_shouldNotChangeOpportunityState() async {
        let viewModel = makeViewModel(
            bonusResult: .failure(URLError(.unknown))
        )

        await viewModel.loadDailyProductionBonuses()

        #expect(viewModel.viewState == .idle)
    }

    // MARK: - Helpers

    private func makeViewModel(
        itemListResult: Result<CraftableItemsData, Error>? = nil,
        repositoryResult: Result<OpportunityRepositoryData, Error> = .failure(
            URLError(.unknown)
        ),
        bonusResult: Result<[DailyProductionBonus], Error> = .success([])
    ) -> OpportunitiesViewModel {

        OpportunitiesViewModel(
            server: .europe,
            itemListService: MockItemListService(
                result: itemListResult ?? .success(makeItemData())
            ),
            opportunityRepository: MockOpportunityRepository(
                result: repositoryResult
            ),
            dailyProductionBonusService: MockDailyProductionBonusService(
                result: bonusResult
            )
        )
    }

    private func makeItemData() -> CraftableItemsData {
        CraftableItemsData(
            weapons: [],
            armor: [],
            gatheringGear: [],
            food: [],
            potions: [],
            offhands: [],
            bags: [],
            capes: [],
            tools: [],
            refining: [],
            journals: []
        )
    }
}

