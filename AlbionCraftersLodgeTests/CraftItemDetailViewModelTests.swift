//
//  CraftItemDetailViewModel.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 5.12.2026.
//

import Foundation
import Testing
@testable import AlbionCraftersLodge

@MainActor
struct CraftItemDetailViewModelTests {

    // MARK: - Initial State

    @Test
    func initialState_shouldBeIdle() {
        let viewModel = makeViewModel()

        #expect(viewModel.viewState == .idle)
    }

    @Test
    func initialValues_shouldBeCorrect() {
        let viewModel = makeViewModel()

        #expect(viewModel.quantity == 1)
        #expect(viewModel.useFocus == false)
        #expect(viewModel.dailyProductionBonus == .none)
        #expect(viewModel.craftDetail == nil)
        #expect(viewModel.journal == nil)
        #expect(viewModel.journalResult == nil)
        #expect(viewModel.requiredResources.isEmpty)
    }

    // MARK: - Error State

    @Test
    func calculate_whenItemListFails_shouldSetErrorState() async {
        let error = URLError(.notConnectedToInternet)

        let viewModel = makeViewModel(
            itemListResult: .failure(error)
        )

        await viewModel.calculate()

        #expect(
            viewModel.viewState == .error(error.localizedDescription)
        )
    }

    @Test
    func calculate_whenItemNotFound_shouldSetErrorState() async {
        let viewModel = makeViewModel(
            itemListResult: .success(makeItemData())
        )

        await viewModel.calculate()

        #expect(viewModel.viewState == .error("Item not found."))
    }

    @Test
    func calculate_whenRecipeNotFound_shouldSetErrorState() async {
        let viewModel = makeViewModel(
            variant: makeVariant(recipes: []),
            itemListResult: .success(makeItemData(items: [makeItem()]))
        )

        await viewModel.calculate()

        #expect(viewModel.viewState == .error("Recipe not found."))
    }

    // MARK: - Successful Calculation

    @Test
    func calculate_whenDataIsValid_shouldSetLoadedState() async {
        let viewModel = makeLoadedScenarioViewModel()

        await viewModel.calculate()

        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.craftDetail != nil)
        #expect(!viewModel.requiredResources.isEmpty)
    }

    @Test
    func calculate_whenMarketDataFails_shouldContinueLocalCalculation() async {
        let viewModel = makeLoadedScenarioViewModel(
            marketDataResult: .failure(
                URLError(.notConnectedToInternet)
            )
        )

        await viewModel.calculate()

        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.craftDetail != nil)
        #expect(!viewModel.requiredResources.isEmpty)
    }

    @Test
    func calculate_whenCacheIsEmpty_shouldContinueCalculation() async {
        let viewModel = makeLoadedScenarioViewModel(snapshot: nil)

        await viewModel.calculate()

        #expect(viewModel.viewState == .loaded)
        #expect(viewModel.craftDetail != nil)
        #expect(viewModel.craftDetail?.estimatedSalePrice.price == nil)
    }

    // MARK: - Quantity

    @Test
    func quantityChanged_shouldRecalculateResources() async throws {
        let viewModel = makeLoadedScenarioViewModel()

        await viewModel.calculate()

        let initialResource = try #require(
            viewModel.requiredResources.first
        )

        viewModel.quantity = 2

        let updatedResource = try #require(
            viewModel.requiredResources.first
        )

        #expect(
            updatedResource.baseAmount == initialResource.baseAmount * 2
        )
    }

    // MARK: - Focus

    @Test
    func focusEnabled_shouldIncreaseReturnRate() async {
        let viewModel = makeLoadedScenarioViewModel()

        await viewModel.calculate()

        let initialReturnRate = viewModel.resourceReturnRate

        viewModel.useFocus = true

        #expect(viewModel.resourceReturnRate > initialReturnRate)
    }

    // MARK: - Helpers

    private func makeViewModel(
        variant: ItemVariant? = nil,
        itemListResult: Result<CraftableItemsData, Error> = .failure(
            URLError(.unknown)
        ),
        marketDataResult: Result<CraftItemMarketData, Error> = .failure(
            URLError(.unknown)
        ),
        snapshot: OpportunitySaleSnapshot? = nil
    ) -> CraftItemDetailViewModel {
        CraftItemDetailViewModel(
            server: .europe,
            variant: variant ?? makeVariant(),
            itemListService: MockItemListService(
                result: itemListResult
            ),
            marketDataRepository: MockCraftItemMarketDataRepository(
                result: marketDataResult
            ),
            opportunityCacheService: MockOpportunityCacheService(
                snapshot: snapshot
            )
        )
    }

    private func makeLoadedScenarioViewModel(
        marketDataResult: Result<CraftItemMarketData, Error>? = nil,
        snapshot: OpportunitySaleSnapshot? = nil
    ) -> CraftItemDetailViewModel {
        makeViewModel(
            variant: makeVariant(),
            itemListResult: .success(
                makeItemData(items: [makeItem()])
            ),
            marketDataResult: marketDataResult ?? .success(
                CraftItemMarketData(
                    resourcePrices: [:],
                    resourceCities: [:],
                    salePrice: nil,
                    saleCity: nil,
                    salePrices: [],
                    salePriceHistoryDays: nil
                )
            ),
            snapshot: snapshot
        )
    }

    private func makeVariant(
        recipes: [Recipe]? = nil
    ) -> ItemVariant {
        ItemVariant(
            uniqueName: "T4_MAIN_SWORD",
            displayName: "Broadsword",
            tier: 4,
            enchantment: 0,
            category: "sword",
            recipes: recipes ?? [makeRecipe()]
        )
    }

    private func makeItem() -> Item {
        Item(
            uniqueName: "T4_MAIN_SWORD",
            displayName: "Broadsword",
            tier: 4,
            kind: "weapon",
            category: "sword",
            twoHanded: false,
            craftOutputAmount: 1,
            recipes: [makeRecipe()]
        )
    }

    private func makeRecipe() -> Recipe {
        Recipe(
            outputAmount: 1,
            resources: [
                Resource(
                    uniqueName: "T4_METALBAR",
                    displayName: "Steel Bar",
                    tier: 4,
                    count: 16,
                    isReturnable: true
                )
            ],
            enchantments: []
        )
    }

    private func makeItemData(
        items: [Item] = []
    ) -> CraftableItemsData {
        CraftableItemsData(
            weapons: items,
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
