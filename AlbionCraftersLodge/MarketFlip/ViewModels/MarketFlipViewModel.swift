//
//  MarketFlipViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import Foundation
import Observation

@Observable
final class MarketFlipViewModel {

    private let marketService: MarketServiceProtocol

    private var prices: [MarketPrice] = []
    private var variants: [ItemVariant] = []

    private(set) var state: ViewState = .idle
    private(set) var opportunities: [MarketFlipOpportunity] = []

    private(set) var sort: MarketFlipSort = .profit
    private(set) var selectedSourceCities: Set<String> = []

    var filteredOpportunities: [MarketFlipOpportunity] {
        guard !selectedSourceCities.isEmpty else {
            return opportunities
        }

        return opportunities.filter { opportunity in
            selectedSourceCities.contains(
                opportunity.sourceCity
            )
        }
    }

    init(
        marketService: MarketServiceProtocol = MarketService()
    ) {
        self.marketService = marketService
    }

    func loadOpportunities(variants: [ItemVariant]) async {
        state = .loading

        self.variants = variants

        let itemIDs = variants.map(\.uniqueName)

        do {
            prices = try await marketService.fetchPrices(
                for: itemIDs
            )

            calculateOpportunities()

            state = .loaded

            print(
                "Flip opportunity count:",
                opportunities.count
            )

        } catch {
            state = .error(
                error.localizedDescription
            )
        }
    }

    func toggleSourceCity(_ city: String) {
        if selectedSourceCities.contains(city) {
            selectedSourceCities.remove(city)
        } else {
            selectedSourceCities.insert(city)
        }
    }

    func clearSourceCities() {
        selectedSourceCities.removeAll()
    }

    func toggleSort() {
        sort = sort == .profit
            ? .newest
            : .profit

        sortOpportunities()
    }

    func setSort(_ newSort: MarketFlipSort) {
        sort = newSort
        sortOpportunities()
    }

    private func calculateOpportunities() {
        opportunities = MarketFlipCalculator.calculate(
            prices: prices,
            variants: variants,
        )

        sortOpportunities()
    }

    private func sortOpportunities() {
        switch sort {

        case .profit:
            opportunities.sort {
                $0.grossProfit > $1.grossProfit
            }

        case .newest:
            opportunities.sort { first, second in
                if first.targetDate == second.targetDate {
                    return first.sourceDate > second.sourceDate
                }

                return first.targetDate > second.targetDate
            }
        }
    }
}

#if DEBUG

extension MarketFlipViewModel {

    static var preview: MarketFlipViewModel {
        let viewModel = MarketFlipViewModel()

        viewModel.opportunities = [
            MarketFlipOpportunity(
                itemID: "T6_MAIN_SWORD",
                displayName: "Master's Broadsword",
                quality: .good,
                sourceCity: "Bridgewatch",
                sourcePrice: 18_500,
                sourceDate: "2026-10-03T17:42:00",
                targetCity: "Lymhurst",
                targetPrice: 27_900,
                targetDate: "2026-10-03T17:45:00"
            ),
            MarketFlipOpportunity(
                itemID: "T7_ARMOR_CLOTH_SET1",
                displayName: "Grandmaster's Scholar Robe",
                quality: .normal,
                sourceCity: "Martlock",
                sourcePrice: 42_000,
                sourceDate: "2026-10-03T17:35:00",
                targetCity: "Fort Sterling",
                targetPrice: 56_500,
                targetDate: "2026-10-03T17:40:00"
            ),
            MarketFlipOpportunity(
                itemID: "T5_SHOES_LEATHER_SET2",
                displayName: "Expert's Hunter Shoes",
                quality: .excellent,
                sourceCity: "Thetford",
                sourcePrice: 11_200,
                sourceDate: "2026-10-03T17:30:00",
                targetCity: "Brecilien",
                targetPrice: 17_800,
                targetDate: "2026-10-03T17:33:00"
            )
        ]

        viewModel.state = .loaded

        return viewModel
    }
}

#endif
