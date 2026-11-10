import Foundation
import Observation


@MainActor
@Observable
final class CraftItemDetailViewModel {

    // MARK: - Dependencies

    private let server:
        AlbionServer

    private let itemListService:
        ItemListServiceProtocol

    private let marketDataRepository:
        CraftItemMarketDataRepositoryProtocol

    private let opportunityCacheService:
        OpportunityCacheService

    private let itemResourceCalculator =
        ItemResourceCalculator()


    // MARK: - Local Data

    private var resolvedRecipe:
        ResolvedRecipe?

    private var localItem:
        Item?

    private var localJournals:
        [Journal] = []

    private var marketData:
        CraftItemMarketData?

    private var saleSnapshot:
        OpportunitySaleSnapshot?


    // MARK: - Properties

    let variant:
        ItemVariant


    var quantity =
        1 {

        didSet {

            recalculateLocalData()
        }
    }


    var useFocus =
        false {

        didSet {

            recalculateLocalData()
        }
    }


    var dailyProductionBonus:
        CraftDailyProductionBonus =
            .none {

        didSet {

            recalculateLocalData()
        }
    }


    private(set) var craftDetail:
        CraftDetail?

    private(set) var journal:
        Journal?

    private(set) var journalResult:
        JournalCalculationResult?


    // MARK: - Computed Properties

    var requiredResources:
        [RequiredResource] {

        craftDetail?
            .requiredResources
            .resources
        ??
        []
    }


    var resourceReturnRate:
        Double {

        craftDetail?
            .returnRate
        ??
        itemResourceCalculator
            .calculateReturnRate(
                isFocusEnabled:
                    useFocus,

                dailyProductionBonus:
                    dailyProductionBonus
                        .rawValue
            )
    }


    // MARK: - State

    private(set) var viewState:
        ViewState =
            .idle


    // MARK: - Init

    init(
        server: AlbionServer,

        variant: ItemVariant,

        itemListService:
            ItemListServiceProtocol =
                ItemListService(),

        marketDataRepository:
            CraftItemMarketDataRepositoryProtocol =
                CraftItemMarketDataRepository.shared,

        opportunityCacheService:
            OpportunityCacheService =
                .shared
    ) {

        self.server =
            server

        self.variant =
            variant

        self.itemListService =
            itemListService

        self.marketDataRepository =
            marketDataRepository

        self.opportunityCacheService =
            opportunityCacheService
    }


    // MARK: - Public Methods

    func calculate()
        async {

        viewState =
            .loading


        do {

            let data =
                try itemListService
                    .fetchData()


            guard
                let item =
                    findItem(
                        in:
                            data.items
                    )
            else {

                viewState =
                    .error(
                        "Item not found."
                    )

                return
            }


            guard
                let recipe =
                    variant
                        .resolvedRecipe(
                            defaultOutputAmount:
                                item
                                    .craftOutputAmount
                                ??
                                1
                        )
            else {

                viewState =
                    .error(
                        "Recipe not found."
                    )

                return
            }


            localItem =
                item

            localJournals =
                data.journals

            resolvedRecipe =
                recipe

            marketData =
                nil


            saleSnapshot =
                await opportunityCacheService
                    .saleSnapshot(
                        server:
                            server,

                        itemUniqueName:
                            variant.uniqueName
                    )


            recalculateLocalData()


            print(
                "CRAFT RECIPE ITEM:",
                variant.uniqueName
            )


            print(
                "CRAFT RECIPE RESOURCE COUNT:",
                recipe.resources.count
            )


            for resource in recipe.resources {

                print(
                    "CRAFT RECIPE RESOURCE:",
                    resource.uniqueName,
                    "COUNT:",
                    resource.count,
                    "RETURNABLE:",
                    resource.isReturnable
                )
            }


            await loadMarketData(
                recipe:
                    recipe
            )


            viewState =
                .loaded

        } catch {

            craftDetail =
                nil

            journal =
                nil

            journalResult =
                nil

            marketData =
                nil

            saleSnapshot =
                nil


            viewState =
                .error(
                    error.localizedDescription
                )
        }
    }


    // MARK: - Market Data

    private func loadMarketData(
        recipe:
            ResolvedRecipe
    ) async {

        let resourceUniqueNames =
            recipe.resources.map {
                $0.uniqueName
            }


        do {

            let result =
                try await marketDataRepository
                    .fetchMarketData(
                        server:
                            server.rawValue,

                        itemUniqueName:
                            variant.uniqueName,

                        resourceUniqueNames:
                            resourceUniqueNames
                    )


            marketData =
                result


            print(
                "CRAFT MARKET SERVER:",
                server.rawValue
            )


            print(
                "CRAFT MARKET RESOURCE PRICE COUNT:",
                result.resourcePrices.count
            )


            recalculateLocalData()

        } catch {

            marketData =
                nil


            print(
                "CRAFT MARKET DATA ERROR:",
                server.rawValue,
                error.localizedDescription
            )


            recalculateLocalData()
        }
    }


    // MARK: - Item

    private func findItem(
        in items:
            [Item]
    ) -> Item? {

        let baseItemID =
            variant.uniqueName
                .split(
                    separator:
                        "@"
                )
                .first
                .map(
                    String.init
                )


        guard
            let baseItemID
        else {

            return nil
        }


        return items.first {
            item in

            item.uniqueName ==
                baseItemID
        }
    }


    // MARK: - Local Calculation

    private func recalculateLocalData() {

        guard
            let resolvedRecipe,
            let localItem
        else {

            return
        }


        let returnRate =
            itemResourceCalculator
                .calculateReturnRate(
                    isFocusEnabled:
                        useFocus,

                    dailyProductionBonus:
                        dailyProductionBonus
                            .rawValue
                )


        let resources =
            itemResourceCalculator
                .calculate(
                    recipe:
                        resolvedRecipe,

                    craftCount:
                        quantity,

                    isFocusEnabled:
                        useFocus,

                    dailyProductionBonus:
                        dailyProductionBonus
                            .rawValue
                )


        let estimatedCraftCost =
            createEstimatedCraftCost(
                resources:
                    resources
            )


        let estimatedSalePrice =
            createEstimatedSalePrice()


        craftDetail =
            CraftDetail(
                returnRate:
                    returnRate,

                requiredResources:
                    RequiredResources(
                        resources:
                            resources
                    ),

                estimatedCraftCost:
                    estimatedCraftCost,

                estimatedSalePrice:
                    estimatedSalePrice
            )


        calculateJournal(
            item:
                localItem,

            journals:
                localJournals
        )
    }


    // MARK: - Estimated Craft Cost

    private func createEstimatedCraftCost(
        resources:
            [RequiredResource]
    ) -> EstimatedCraftCost {

        guard
            let marketData
        else {

            return EstimatedCraftCost(
                resources:
                    [],

                totalCost:
                    nil
            )
        }


        var resourceCosts:
            [CraftResourceCost] =
                []

        var totalCost =
            0

        var hasMissingPrice =
            false


        for resource in resources {

            let unitPrice =
                marketData
                    .resourcePrices[
                        resource.uniqueName
                    ]
                ??
                nil


            let city =
                marketData
                    .resourceCities[
                        resource.uniqueName
                    ]
                ??
                nil


            let totalPrice:
                Int?


            if let unitPrice {

                totalPrice =
                    unitPrice
                    *
                    resource.requiredAmount


                totalCost +=
                    totalPrice
                    ??
                    0

            } else {

                totalPrice =
                    nil

                hasMissingPrice =
                    true
            }


            resourceCosts.append(
                CraftResourceCost(
                    uniqueName:
                        resource.uniqueName,

                    unitPrice:
                        unitPrice,

                    totalPrice:
                        totalPrice,

                    city:
                        city
                )
            )
        }


        return EstimatedCraftCost(
            resources:
                resourceCosts,

            totalCost:
                hasMissingPrice
                    ? nil
                    : totalCost
        )
    }


    // MARK: - Estimated Sale Price

    private func createEstimatedSalePrice()
        -> EstimatedSalePrice {

        guard
            let saleSnapshot
        else {

            return EstimatedSalePrice(
                price:
                    nil,

                city:
                    nil,

                prices:
                    [],

                historyDays:
                    nil
            )
        }


        let prices =
            saleSnapshot
                .salePrices
                .compactMap {
                    price
                    -> SaleCityPrice? in

                    guard
                        let city =
                            cityName(
                                for:
                                    price.cityID
                            )
                    else {

                        return nil
                    }


                    return SaleCityPrice(
                        city:
                            city,

                        price:
                            price.price
                    )
                }


        let saleCity =
            saleSnapshot
                .saleCityID
                .flatMap {
                    cityName(
                        for:
                            $0
                    )
                }


        return EstimatedSalePrice(
            price:
                saleSnapshot.salePrice,

            city:
                saleCity,

            prices:
                prices,

            historyDays:
                saleSnapshot
                    .salePriceHistoryDays
        )
    }


    // MARK: - City

    private func cityName(
        for cityID: Int
    ) -> String? {

        switch cityID {

        case 1:
            return "Lymhurst"

        case 2:
            return "Bridgewatch"

        case 3:
            return "Martlock"

        case 4:
            return "Thetford"

        case 5:
            return "Fort Sterling"

        case 6:
            return "Brecilien"

        default:
            return nil
        }
    }


    // MARK: - Journal

    private func calculateJournal(
        item:
            Item,

        journals:
            [Journal]
    ) {

        guard
            let journal =
                journals.first(
                    where: {
                        journal in

                        journal.tier ==
                            item.tier
                        &&
                        journal.validItems
                            .contains(
                                item.uniqueName
                            )
                    }
                )
        else {

            self.journal =
                nil

            journalResult =
                nil

            return
        }


        self.journal =
            journal


        journalResult =
            JournalCalculator
                .calculate(
                    item:
                        item,

                    journal:
                        journal,

                    enchantment:
                        variant.enchantment,

                    craftCount:
                        quantity
                )
    }
}


#if DEBUG

extension CraftItemDetailViewModel {

    static var preview:
        CraftItemDetailViewModel {

        CraftItemDetailViewModel(
            server:
                .europe,

            variant:
                .preview
        )
    }
}

#endif
