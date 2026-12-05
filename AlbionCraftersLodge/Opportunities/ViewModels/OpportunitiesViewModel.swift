//
//  ItemListViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class OpportunitiesViewModel {

    // MARK: - Dependencies

    private let server: AlbionServer
    private let itemListService: ItemListServiceProtocol
    private let opportunityRepository: OpportunityRepositoryProtocol
    private let dailyProductionBonusService: DailyProductionBonusServiceProtocol

    // MARK: - Categories

    let allCategories: [String] = AllowedCategories.filterValues

    private(set) var selectedCategories: Set<String> = []

    // MARK: - Data

    private(set) var variants: [ItemVariant] = []
    private(set) var dailyProductionBonuses: [DailyProductionBonus] = []

    private var allOpportunities: [Opportunity] = []
    private var itemUniqueNamesByID: [String: String] = [:]
    private var variantsByUniqueName: [String: ItemVariant] = [:]

    // MARK: - State

    private(set) var viewState: ViewState = .idle
    private(set) var dailyProductionBonusState: ViewState = .idle

    // MARK: - Computed Properties

    var opportunities: [Opportunity] {

        guard !selectedCategories.isEmpty else {
            return allOpportunities
        }

        return allOpportunities.filter { opportunity in

            guard let variant = variant(for: opportunity) else {
                return false
            }

            return matchesSelectedCategories(variant)
        }
    }

    // MARK: - Init

    init(
        server: AlbionServer,
        itemListService: ItemListServiceProtocol,
        opportunityRepository: OpportunityRepositoryProtocol,
        dailyProductionBonusService: DailyProductionBonusServiceProtocol
    ) {
        self.server = server
        self.itemListService = itemListService
        self.opportunityRepository = opportunityRepository
        self.dailyProductionBonusService = dailyProductionBonusService
    }

    // MARK: - Load Opportunities

    func loadOpportunities() async {

        guard !Task.isCancelled else { return }

        let previousState = viewState
        viewState = .loading

        do {
            let data = try itemListService.fetchData()

            let loadedVariants = ItemVariantMapper.createCraftableVariants(
                from: data.items
            )

            let repositoryData = try await opportunityRepository
                .getOpportunities(server: server)

            try Task.checkCancellation()

            variants = loadedVariants

            variantsByUniqueName = Dictionary(
                uniqueKeysWithValues: loadedVariants.map {
                    ($0.uniqueName, $0)
                }
            )

            allOpportunities = repositoryData.opportunities
            itemUniqueNamesByID = repositoryData.itemUniqueNamesByID

            #if DEBUG
            print("OPPORTUNITY COUNT:", allOpportunities.count)
            print("OPPORTUNITY ITEM MAP COUNT:", itemUniqueNamesByID.count)
            #endif

            viewState = .loaded

        } catch {
            if Task.isCancelled ||
                error is CancellationError ||
                (error as? URLError)?.code == .cancelled {

                viewState = previousState
                return
            }

            #if DEBUG
            print("OPPORTUNITY LOAD ERROR:", error)
            #endif

            clearOpportunityData()

            viewState = .error(error.localizedDescription)
        }
    }

    // MARK: - Daily Production Bonus

    func loadDailyProductionBonuses() async {

        guard !Task.isCancelled else { return }

        let previousState = dailyProductionBonusState
        dailyProductionBonusState = .loading

        do {
            let bonuses = try await dailyProductionBonusService
                .fetchDailyProductionBonuses(server: server)

            try Task.checkCancellation()

            dailyProductionBonuses = bonuses
            dailyProductionBonusState = .loaded

        } catch {
            if Task.isCancelled ||
                error is CancellationError ||
                (error as? URLError)?.code == .cancelled {

                dailyProductionBonusState = previousState
                return
            }

            #if DEBUG
            print("DAILY PRODUCTION BONUS LOAD ERROR:", error)
            #endif

            dailyProductionBonuses = []
            dailyProductionBonusState = .error(error.localizedDescription)
        }
    }

    // MARK: - Category Selection

    func toggleCategory(_ category: String) {

        if selectedCategories.contains(category) {
            selectedCategories.remove(category)
        } else {
            selectedCategories.insert(category)
        }
    }

    func clearCategories() {
        selectedCategories.removeAll()
    }

    // MARK: - Variant

    func variant(for opportunity: Opportunity) -> ItemVariant? {

        guard let uniqueName = itemUniqueNamesByID[opportunity.id] else {
            return nil
        }

        return variantsByUniqueName[uniqueName]
    }

    // MARK: - Category Filtering

    private func matchesSelectedCategories(
        _ variant: ItemVariant
    ) -> Bool {

        if selectedCategories.contains(variant.category) {
            return true
        }

        if selectedCategories.contains("tools"),
           AllowedCategories.toolCategories.contains(variant.category) {
            return true
        }

        if selectedCategories.contains("gathering_gear"),
           AllowedCategories.gatheringGearCategories.contains(variant.category) {
            return true
        }

        return false
    }

    // MARK: - Data Management

    private func clearOpportunityData() {

        allOpportunities = []
        itemUniqueNamesByID = [:]
        variants = []
        variantsByUniqueName = [:]
    }
}
