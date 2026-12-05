import Foundation
import Supabase


struct SupabaseCraftItemMarketDataService {

    // MARK: - Dependencies

    private let client:
        SupabaseClient


    // MARK: - Init

    init(
        client: SupabaseClient
    ) {

        self.client =
            client
    }


    // MARK: - Public Methods

    func fetchMarketData(
        server: String,
        itemUniqueName: String,
        resourceUniqueNames: [String]
    ) async throws -> CraftItemMarketData {

        print(
            "CRAFT RESOURCE NETWORK FETCH:",
            itemUniqueName
        )


        let resources =
            try await fetchResourceData(
                server:
                    server,

                resourceUniqueNames:
                    resourceUniqueNames
            )


        var resourcePrices:
            [String: Int?] = [:]

        var resourceCities:
            [String: String?] = [:]


        for uniqueName in resourceUniqueNames {

            resourcePrices[
                uniqueName
            ] =
                resources[
                    uniqueName
                ]?
                .price


            resourceCities[
                uniqueName
            ] =
                resources[
                    uniqueName
                ]?
                .city
        }


        print(
            "CRAFT MARKET RESOURCE PRICE COUNT:",
            resourcePrices
                .compactMapValues {
                    $0
                }
                .count
        )


        return CraftItemMarketData(
            resourcePrices:
                resourcePrices,

            resourceCities:
                resourceCities,

            salePrice:
                nil,

            saleCity:
                nil,

            salePrices:
                [],

            salePriceHistoryDays:
                nil
        )
    }


    // MARK: - Resource Data

    private func fetchResourceData(
        server: String,
        resourceUniqueNames: [String]
    ) async throws
        -> [String: ResourceMarketData] {

        guard
            !resourceUniqueNames.isEmpty
        else {

            return [:]
        }


        let originalUniqueNames =
            Array(
                Set(
                    resourceUniqueNames
                )
            )


        let lookupUniqueNames =
            Array(
                Set(
                    originalUniqueNames
                        .flatMap {
                            databaseUniqueNameCandidates(
                                for:
                                    $0
                            )
                        }
                )
            )


        let itemRows:
            [ItemIDRow] =
            try await client
                .from(
                    "items"
                )
                .select(
                    """
                    id,
                    unique_name
                    """
                )
                .in(
                    "unique_name",
                    values:
                        lookupUniqueNames
                )
                .execute()
                .value


        let itemIDs =
            itemRows.map {
                Int(
                    $0.id
                )
            }


        guard
            !itemIDs.isEmpty
        else {

            return [:]
        }


        let priceRows:
            [ResourcePriceRow] =
            try await client
                .from(
                    "resource_prices"
                )
                .select(
                    """
                    item_id,
                    price,
                    city_id,
                    history_days
                    """
                )
                .eq(
                    "server",
                    value:
                        server
                )
                .in(
                    "item_id",
                    values:
                        itemIDs
                )
                .execute()
                .value


        let priceByItemID =
            Dictionary(
                uniqueKeysWithValues:
                    priceRows.map {
                        (
                            $0.itemID,
                            $0
                        )
                    }
            )


        var result:
            [String: ResourceMarketData] = [:]


        for originalUniqueName in originalUniqueNames {

            let candidates =
                databaseUniqueNameCandidates(
                    for:
                        originalUniqueName
                )


            var matchingItem:
                ItemIDRow?


            for candidate in candidates {

                if let item =
                    itemRows.first(
                        where: {
                            $0.uniqueName ==
                                candidate
                        }
                    )
                {

                    matchingItem =
                        item

                    break
                }
            }


            guard
                let matchingItem
            else {

                print(
                    "CRAFT RESOURCE ITEM NOT FOUND:",
                    originalUniqueName,
                    candidates
                )

                continue
            }


            guard
                let priceRow =
                    priceByItemID[
                        matchingItem.id
                    ]
            else {

                print(
                    "CRAFT RESOURCE PRICE NOT FOUND:",
                    originalUniqueName,
                    matchingItem.uniqueName
                )

                continue
            }


            result[
                originalUniqueName
            ] =
                ResourceMarketData(
                    price:
                        Int(
                            priceRow.price
                        ),

                    city:
                        cityName(
                            for:
                                priceRow.cityID
                        )
                )
        }


        return result
    }


    // MARK: - Unique Name Mapping

    private func databaseUniqueNameCandidates(
        for uniqueName: String
    ) -> [String] {

        var candidates = [
            uniqueName
        ]


        guard
            !uniqueName.contains("@"),
            let level =
                extractLevel(
                    from:
                        uniqueName
                )
        else {

            return candidates
        }


        candidates.append(
            "\(uniqueName)@\(level)"
        )


        return candidates
    }


    private func extractLevel(
        from uniqueName: String
    ) -> Int? {

        guard
            let range =
                uniqueName.range(
                    of:
                        "_LEVEL",
                    options:
                        .backwards
                )
        else {

            return nil
        }


        let levelText =
            uniqueName[
                range.upperBound...
            ]


        guard
            let level =
                Int(
                    levelText
                ),
            (1...4).contains(
                level
            )
        else {

            return nil
        }


        return level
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
}


// MARK: - Internal Models

private struct ResourceMarketData {

    let price:
        Int

    let city:
        String?
}


// MARK: - Database Models

private struct ItemIDRow:
    Decodable {

    let id:
        Int64

    let uniqueName:
        String


    enum CodingKeys:
        String,
        CodingKey {

        case id

        case uniqueName =
            "unique_name"
    }
}


private struct ResourcePriceRow:
    Decodable {

    let itemID:
        Int64

    let price:
        Int64

    let cityID:
        Int


    enum CodingKeys:
        String,
        CodingKey {

        case itemID =
            "item_id"

        case price

        case cityID =
            "city_id"
    }
}
