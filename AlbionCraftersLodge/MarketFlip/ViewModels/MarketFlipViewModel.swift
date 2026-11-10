//
//  SupabaseMarketFlipViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.10.2026.
//

import Foundation
import Observation


@MainActor
@Observable
final class MarketFlipViewModel {

    // MARK: - Dependencies

    private let server: AlbionServer

    private let itemListService:
        ItemListServiceProtocol

    private let marketFlipService:
        SupabaseMarketFlipService


    // MARK: - Pagination

    private let pageSize =
        100

    private var nextOffset =
        0

    private var isLoadingMore =
        false


    // MARK: - Local Data

    private var variantsByUniqueName:
        [String: ItemVariant] = [:]


    // MARK: - Properties

    private(set) var opportunities:
        [MarketFlipOpportunity] = []

    private(set) var selectedSourceCities:
        Set<String> = []

    private(set) var sort:
        MarketFlipSort = .profit

    private(set) var hasMore =
        true


    // MARK: - Computed Properties

    var filteredOpportunities:
        [MarketFlipOpportunity] {

        if selectedSourceCities.isEmpty {
            return opportunities
        }


        return opportunities.filter {
            opportunity in

            selectedSourceCities.contains(
                opportunity.buyCity
            )
        }
    }


    // MARK: - State

    private(set) var viewState:
        ViewState = .idle


    // MARK: - Init

    init(
        server: AlbionServer,

        itemListService:
            ItemListServiceProtocol =
                ItemListService(),

        marketFlipService:
            SupabaseMarketFlipService =
                SupabaseMarketFlipService()
    ) {

        self.server =
            server

        self.itemListService =
            itemListService

        self.marketFlipService =
            marketFlipService
    }


    // MARK: - Public Methods

    func loadMarketFlips() async {

        if case .loading =
            viewState {

            return
        }


        viewState =
            .loading


        opportunities =
            []

        variantsByUniqueName =
            [:]

        nextOffset =
            0

        hasMore =
            true

        isLoadingMore =
            false


        do {

            // MARK: Local Metadata

            let data =
                try itemListService
                    .fetchData()


            let variants =
                ItemVariantMapper
                    .createCraftableVariants(
                        from:
                            data.items
                    )


            for variant in variants {

                variantsByUniqueName[
                    variant.uniqueName
                ] =
                    variant
            }


            print(
                "MARKET FLIP LOCAL VARIANT COUNT:",
                variants.count
            )


            // MARK: Backend

            try await loadFirstPage()


            viewState =
                .loaded

        } catch {

            opportunities =
                []


            print(
                "MARKET FLIP ERROR:",
                error
            )


            viewState =
                .error(
                    error.localizedDescription
                )
        }
    }


    func loadMore() async {

        guard
            hasMore,
            !isLoadingMore
        else {
            return
        }


        isLoadingMore =
            true


        defer {

            isLoadingMore =
                false
        }


        do {

            let flips =
                try await marketFlipService
                    .fetchMarketFlips(
                        server:
                            server,

                        sort:
                            sort,

                        limit:
                            pageSize,

                        offset:
                            nextOffset
                    )


            let mapped =
                mapOpportunities(
                    flips
                )


            opportunities.append(
                contentsOf:
                    mapped
            )


            nextOffset +=
                flips.count


            hasMore =
                flips.count ==
                pageSize


            print(
                "MARKET FLIP NEXT PAGE BACKEND COUNT:",
                server.rawValue,
                flips.count
            )

            print(
                "MARKET FLIP NEXT PAGE MAPPED COUNT:",
                mapped.count
            )

            print(
                "MARKET FLIP TOTAL COUNT:",
                opportunities.count
            )

        } catch {

            print(
                "MARKET FLIP LOAD MORE ERROR:",
                error
            )
        }
    }


    func toggleSourceCity(
        _ city: String
    ) {

        if selectedSourceCities.contains(
            city
        ) {

            selectedSourceCities.remove(
                city
            )

        } else {

            selectedSourceCities.insert(
                city
            )
        }
    }


    func toggleSort() {

        switch sort {

        case .profit:

            sort =
                .recent


        case .recent:

            sort =
                .profit
        }


        Task {

            await reloadForCurrentSort()
        }
    }


    // MARK: - Loading

    private func loadFirstPage()
        async throws {

        let flips =
            try await marketFlipService
                .fetchMarketFlips(
                    server:
                        server,

                    sort:
                        sort,

                    limit:
                        pageSize,

                    offset:
                        0
                )


        opportunities =
            mapOpportunities(
                flips
            )


        nextOffset =
            flips.count


        hasMore =
            flips.count ==
            pageSize


        print(
            "MARKET FLIP BACKEND COUNT:",
            server.rawValue,
            flips.count
        )

        print(
            "MARKET FLIP MAPPED COUNT:",
            opportunities.count
        )
    }


    private func reloadForCurrentSort()
        async {

        guard
            !variantsByUniqueName.isEmpty
        else {

            await loadMarketFlips()

            return
        }


        viewState =
            .loading

        opportunities =
            []

        nextOffset =
            0

        hasMore =
            true

        isLoadingMore =
            false


        do {

            try await loadFirstPage()


            viewState =
                .loaded


            print(
                "MARKET FLIP SORT RELOADED:",
                server.rawValue,
                sort
            )

        } catch {

            opportunities =
                []


            print(
                "MARKET FLIP SORT ERROR:",
                error
            )


            viewState =
                .error(
                    error.localizedDescription
                )
        }
    }


    // MARK: - Mapping

    private func mapOpportunities(
        _ flips: [MarketFlip]
    ) -> [MarketFlipOpportunity] {

        var result:
            [MarketFlipOpportunity] = []


        for flip in flips {

            guard
                let variant =
                    variantsByUniqueName[
                        flip.uniqueName
                    ]
            else {

                print(
                    "MARKET FLIP LOCAL ITEM NOT FOUND:",
                    flip.uniqueName
                )

                continue
            }


            result.append(
                MarketFlipOpportunity(
                    itemID:
                        flip.uniqueName,

                    displayName:
                        variant.displayName,

                    tier:
                        variant.tier,

                    enchantment:
                        variant.enchantment,

                    quality:
                        flip.quality,

                    buyCity:
                        flip.buyCityName,

                    buyPrice:
                        flip.buyPrice,

                    buyPriceDate:
                        flip.buyPriceUpdatedAt,

                    sellCity:
                        flip.sellCityName,

                    sellPrice:
                        flip.sellPrice,

                    sellPriceDate:
                        flip.sellPriceUpdatedAt,

                    profit:
                        flip.profit,

                    profitMargin:
                        flip.profitMargin
                )
            )
        }


        return result
    }
}


#if DEBUG

extension MarketFlipViewModel {

    static var preview:
        MarketFlipViewModel {

        MarketFlipViewModel(
            server:
                .europe
        )
    }
}

#endif
