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
    private let opportunityRepository: OpportunityRepository
    private let dailyProductionBonusService: DailyProductionBonusServiceProtocol


    // MARK: - Categories

    let allCategories: [String] = AllowedCategories.filterValues

    private(set) var selectedCategories:
        Set<String> = []


    // MARK: - Data

    private(set) var variants: [ItemVariant] = []
    private(set) var dailyProductionBonuses: [DailyProductionBonus] = []
    private var allOpportunities: [Opportunity] = []
    private var itemUniqueNamesByID: [String: String] = [:]
    private var variantsByUniqueName: [String: ItemVariant] = [:]


    // MARK: - State

    private(set) var viewState: ViewState = .idle

    private(set) var dailyProductionBonusState: ViewState = .idle


    // MARK: - Filtered Opportunities

    var opportunities: [Opportunity] {

        if selectedCategories.isEmpty {
            return allOpportunities
        }

        return allOpportunities.filter {
            opportunity in

            guard let variant =
                variant(
                    for: opportunity
                )
            else {

                return false
            }


            // Normal kategoriler

            if selectedCategories.contains(
                variant.category
            ) {

                return true
            }


            // Tüm Tools

            if selectedCategories.contains(
                "tools"
            ),
            AllowedCategories
                .toolCategories
                .contains(
                    variant.category
                ) {

                return true
            }


            // Tüm Gathering Gear

            if selectedCategories.contains(
                "gathering_gear"
            ),
            AllowedCategories
                .gatheringGearCategories
                .contains(
                    variant.category
                ) {

                return true
            }


            return false
        }
    }


    // MARK: - Init

    init(
        server: AlbionServer,

        itemListService:
            ItemListServiceProtocol =
            ItemListService(),

        opportunityRepository:
            OpportunityRepository =
            OpportunityRepository(
                service:
                    SupabaseOpportunityService(),

                cacheService:
                    OpportunityCacheService()
            ),

        dailyProductionBonusService:
            DailyProductionBonusServiceProtocol =
            SupabaseDailyProductionBonusService()
    ) {

        self.server =
            server

        self.itemListService =
            itemListService

        self.opportunityRepository =
            opportunityRepository

        self.dailyProductionBonusService =
            dailyProductionBonusService
    }


    // MARK: - Load Opportunities

    func loadOpportunities()
        async {

        viewState =
            .loading


        do {

            let data =
                try itemListService
                    .fetchData()


            variants =
                ItemVariantMapper
                    .createCraftableVariants(
                        from:
                            data.items
                    )


            variantsByUniqueName =
                Dictionary(
                    uniqueKeysWithValues:
                        variants.map {
                            variant in

                            (
                                variant.uniqueName,
                                variant
                            )
                        }
                )


            let repositoryData =
                try await opportunityRepository
                    .getOpportunities(
                        server:
                            server
                    )


            // DEBUG

            print(
                "OPPORTUNITY IOS COUNT:",
                repositoryData
                    .opportunities
                    .count
            )

            print(
                "OPPORTUNITY ITEM MAP COUNT:",
                repositoryData
                    .itemUniqueNamesByID
                    .count
            )


            allOpportunities =
                repositoryData
                    .opportunities


            itemUniqueNamesByID =
                repositoryData
                    .itemUniqueNamesByID


            print(
                "OPPORTUNITY FINAL COUNT:",
                allOpportunities.count
            )


            print(
                "OPPORTUNITY ITEM MAPPING COUNT:",
                itemUniqueNamesByID.count
            )


            viewState =
                .loaded

        } catch {

            print(
                "OPPORTUNITY LOAD ERROR:",
                error
            )


            allOpportunities =
                []

            itemUniqueNamesByID =
                [:]

            variants =
                []

            variantsByUniqueName =
                [:]


            viewState =
                .error(
                    error.localizedDescription
                )
        }
    }


    // MARK: - Daily Production Bonus

    func loadDailyProductionBonuses()
        async {

        dailyProductionBonusState =
            .loading


        do {

            dailyProductionBonuses =
                try await dailyProductionBonusService
                    .fetchDailyProductionBonuses(
                        server:
                            server
                    )


            dailyProductionBonusState =
                .loaded

        } catch {

            print(
                "DAILY PRODUCTION BONUS LOAD ERROR:",
                error
            )


            dailyProductionBonuses =
                []


            dailyProductionBonusState =
                .error(
                    error.localizedDescription
                )
        }
    }


    // MARK: - Category Selection

    func toggleCategory(
        _ category: String
    ) {

        if selectedCategories.contains(
            category
        ) {

            selectedCategories.remove(
                category
            )

        } else {

            selectedCategories.insert(
                category
            )
        }
    }


    func clearCategories() {

        selectedCategories
            .removeAll()
    }


    // MARK: - Variant

    func variant(
        for opportunity:
            Opportunity
    ) -> ItemVariant? {

        guard let uniqueName =
            itemUniqueNamesByID[
                opportunity.id
            ]
        else {

            return nil
        }


        return variantsByUniqueName[
            uniqueName
        ]
    }
}
