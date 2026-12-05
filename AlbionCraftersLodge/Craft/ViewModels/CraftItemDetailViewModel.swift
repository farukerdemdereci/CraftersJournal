//
//  CraftItemDetailViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.09.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class CraftItemDetailViewModel {

    // MARK: - Dependencies

    private let server: AlbionServer
    private let itemListService: ItemListServiceProtocol
    private let marketDataRepository: CraftItemMarketDataRepositoryProtocol
    private let opportunityCacheService: OpportunityCacheServiceProtocol

    private let itemResourceCalculator = ItemResourceCalculator()

    // MARK: - Local Data

    private var resolvedRecipe: ResolvedRecipe?
    private var localItem: Item?
    private var marketData: CraftItemMarketData?
    private var saleSnapshot: OpportunitySaleSnapshot?

    // MARK: - Properties

    let variant: ItemVariant

    var quantity = 1 {
        didSet {
            recalculateLocalData()
        }
    }

    var useFocus = false {
        didSet {
            recalculateLocalData()
        }
    }

    var dailyProductionBonus: CraftDailyProductionBonus = .none {
        didSet {
            recalculateLocalData()
        }
    }

    private(set) var craftDetail: CraftDetail?
    private(set) var journal: Journal?
    private(set) var journalResult: JournalCalculationResult?

    // MARK: - Computed Properties

    var requiredResources: [RequiredResource] {
        craftDetail?.requiredResources.resources ?? []
    }

    var resourceReturnRate: Double {
        craftDetail?.returnRate ??
        itemResourceCalculator.calculateReturnRate(
            isFocusEnabled: useFocus,
            dailyProductionBonus: dailyProductionBonus.rawValue
        )
    }

    // MARK: - State

    private(set) var viewState: ViewState = .idle

    // MARK: - Init

    init(
        server: AlbionServer,
        variant: ItemVariant,
        itemListService: ItemListServiceProtocol,
        marketDataRepository: CraftItemMarketDataRepositoryProtocol,
        opportunityCacheService: OpportunityCacheServiceProtocol
    ) {
        self.server = server
        self.variant = variant
        self.itemListService = itemListService
        self.marketDataRepository = marketDataRepository
        self.opportunityCacheService = opportunityCacheService
    }

    // MARK: - Public Methods

    func calculate() async {

        guard !Task.isCancelled else { return }

        viewState = .loading
        clearCraftData()

        do {
            let data = try itemListService.fetchData()

            guard let item = findItem(in: data.items) else {
                viewState = .error("Item not found.")
                return
            }

            guard let recipe = variant.resolvedRecipe(
                defaultOutputAmount: item.craftOutputAmount ?? 1
            ) else {
                viewState = .error("Recipe not found.")
                return
            }

            let snapshot = await opportunityCacheService.saleSnapshot(
                server: server,
                itemUniqueName: variant.uniqueName
            )

            try Task.checkCancellation()

            localItem = item
            resolvedRecipe = recipe
            journal = findJournal(
                for: item,
                in: data.journals
            )
            saleSnapshot = snapshot

            recalculateLocalData()

            try await loadMarketData(recipe: recipe)

            try Task.checkCancellation()

            viewState = .loaded

        } catch {
            clearCraftData()

            if Task.isCancelled ||
                error is CancellationError ||
                (error as? URLError)?.code == .cancelled {

                viewState = .idle
                return
            }

            viewState = .error(error.localizedDescription)
        }
    }

    // MARK: - Market Data

    private func loadMarketData(
        recipe: ResolvedRecipe
    ) async throws {

        let resourceUniqueNames = recipe.resources.map {
            $0.uniqueName
        }

        do {
            let result = try await marketDataRepository.fetchMarketData(
                server: server.rawValue,
                itemUniqueName: variant.uniqueName,
                resourceUniqueNames: resourceUniqueNames
            )

            try Task.checkCancellation()

            marketData = result

        } catch {
            try Task.checkCancellation()

            if error is CancellationError ||
                (error as? URLError)?.code == .cancelled {

                throw error
            }

            marketData = nil

            #if DEBUG
            print(
                "CRAFT MARKET DATA ERROR:",
                error.localizedDescription
            )
            #endif
        }

        recalculateLocalData()
    }

    // MARK: - Item

    private func findItem(in items: [Item]) -> Item? {

        let baseItemID = variant.uniqueName
            .split(separator: "@")
            .first
            .map(String.init)

        guard let baseItemID else {
            return nil
        }

        return items.first {
            $0.uniqueName == baseItemID
        }
    }

    // MARK: - Local Calculation

    private func recalculateLocalData() {

        guard let resolvedRecipe, let localItem else {
            return
        }

        let returnRate = itemResourceCalculator.calculateReturnRate(
            isFocusEnabled: useFocus,
            dailyProductionBonus: dailyProductionBonus.rawValue
        )

        let resources = itemResourceCalculator.calculate(
            recipe: resolvedRecipe,
            craftCount: quantity,
            isFocusEnabled: useFocus,
            dailyProductionBonus: dailyProductionBonus.rawValue
        )

        let estimatedCraftCost = CraftCostCalculator.calculate(
            resources: resources,
            marketData: marketData
        )

        let estimatedSalePrice = EstimatedSalePriceMapper.map(
            from: saleSnapshot
        )

        craftDetail = CraftDetail(
            returnRate: returnRate,
            requiredResources: RequiredResources(
                resources: resources
            ),
            estimatedCraftCost: estimatedCraftCost,
            estimatedSalePrice: estimatedSalePrice
        )

        recalculateJournal(item: localItem)
    }

    // MARK: - Journal

    private func findJournal(
        for item: Item,
        in journals: [Journal]
    ) -> Journal? {

        journals.first { journal in
            journal.tier == item.tier &&
            journal.validItems.contains(item.uniqueName)
        }
    }

    private func recalculateJournal(item: Item) {

        guard let journal else {
            journalResult = nil
            return
        }

        journalResult = JournalCalculator.calculate(
            item: item,
            journal: journal,
            enchantment: variant.enchantment,
            craftCount: quantity
        )
    }

    // MARK: - Data Management

    private func clearCraftData() {

        resolvedRecipe = nil
        localItem = nil
        marketData = nil
        saleSnapshot = nil
        craftDetail = nil
        journal = nil
        journalResult = nil
    }
}

