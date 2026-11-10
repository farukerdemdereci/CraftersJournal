import Foundation


struct OpportunityCacheEntry {

    let generatedAt:
        String

    let rowCount:
        Int

    let opportunities:
        [Opportunity]

    let itemUniqueNamesByID:
        [String: String]
}


struct OpportunitySaleSnapshot {

    let salePrice:
        Double

    let saleCityID:
        Int?

    let salePriceHistoryDays:
        Int?

    let salePrices:
        [OpportunitySaleCityPrice]
}


actor OpportunityCacheService {

    // MARK: - Shared

    static let shared =
        OpportunityCacheService()


    // MARK: - Constants

    private let schemaVersion =
        2


    // MARK: - Memory Cache

    private var memoryEntries:
        [String: OpportunityCacheEntry] =
        [:]


    // MARK: - Load

    func load(
        server: AlbionServer
    ) -> OpportunityCacheEntry? {

        let key =
            server.rawValue


        if let entry =
            memoryEntries[
                key
            ]
        {

            print(
                "OPPORTUNITY LOCAL CACHE HIT:",
                entry.rowCount
            )

            print(
                "OPPORTUNITY LOCAL VERSION:",
                entry.generatedAt
            )


            return entry
        }


        let fileURL =
            cacheURL(
                server:
                    server
            )


        guard
            FileManager.default
                .fileExists(
                    atPath:
                        fileURL.path
                )
        else {

            print(
                "OPPORTUNITY LOCAL CACHE MISS"
            )

            return nil
        }


        do {

            let data =
                try Data(
                    contentsOf:
                        fileURL
                )


            let payload =
                try JSONDecoder()
                    .decode(
                        OpportunityCachePayload.self,
                        from:
                            data
                    )


            guard
                payload.schemaVersion ==
                schemaVersion
            else {

                try? FileManager.default
                    .removeItem(
                        at:
                            fileURL
                    )


                print(
                    "OPPORTUNITY CACHE SCHEMA CHANGED"
                )


                return nil
            }


            guard
                payload.rowCount ==
                payload.opportunities.count
            else {

                try? FileManager.default
                    .removeItem(
                        at:
                            fileURL
                    )


                print(
                    "OPPORTUNITY CACHE INVALID ROW COUNT"
                )


                return nil
            }


            let entry =
                OpportunityCacheEntry(
                    generatedAt:
                        payload.generatedAt,

                    rowCount:
                        payload.rowCount,

                    opportunities:
                        payload.opportunities,

                    itemUniqueNamesByID:
                        payload.itemUniqueNamesByID
                )


            memoryEntries[
                key
            ] =
                entry


            print(
                "OPPORTUNITY LOCAL CACHE HIT:",
                entry.rowCount
            )


            print(
                "OPPORTUNITY LOCAL VERSION:",
                entry.generatedAt
            )


            return entry

        } catch {

            try? FileManager.default
                .removeItem(
                    at:
                        fileURL
                )


            print(
                "OPPORTUNITY LOCAL CACHE ERROR:",
                error.localizedDescription
            )


            return nil
        }
    }


    // MARK: - Save

    func save(
        generatedAt: String,
        rowCount: Int,
        opportunities: [Opportunity],
        itemUniqueNamesByID: [String: String],
        server: AlbionServer
    ) throws {

        let payload =
            OpportunityCachePayload(
                schemaVersion:
                    schemaVersion,

                generatedAt:
                    generatedAt,

                rowCount:
                    rowCount,

                opportunities:
                    opportunities,

                itemUniqueNamesByID:
                    itemUniqueNamesByID
            )


        let data =
            try JSONEncoder()
                .encode(
                    payload
                )


        let fileURL =
            cacheURL(
                server:
                    server
            )


        try createDirectoryIfNeeded()


        try data.write(
            to:
                fileURL,

            options:
                .atomic
        )


        memoryEntries[
            server.rawValue
        ] =
            OpportunityCacheEntry(
                generatedAt:
                    generatedAt,

                rowCount:
                    rowCount,

                opportunities:
                    opportunities,

                itemUniqueNamesByID:
                    itemUniqueNamesByID
            )


        print(
            "OPPORTUNITY LOCAL CACHE SAVED:",
            opportunities.count
        )


        print(
            "OPPORTUNITY LOCAL VERSION SAVED:",
            generatedAt
        )
    }


    // MARK: - Sale Snapshot

    func saleSnapshot(
        server: AlbionServer,
        itemUniqueName: String
    ) -> OpportunitySaleSnapshot? {

        guard
            let entry =
                load(
                    server:
                        server
                )
        else {

            print(
                "OPPORTUNITY SALE CACHE MISS:",
                itemUniqueName
            )

            return nil
        }


        guard
            let itemID =
                entry
                    .itemUniqueNamesByID
                    .first(
                        where: {
                            $0.value ==
                                itemUniqueName
                        }
                    )?
                    .key
        else {

            print(
                "OPPORTUNITY SALE ITEM NOT FOUND:",
                itemUniqueName
            )

            return nil
        }


        guard
            let opportunity =
                entry
                    .opportunities
                    .first(
                        where: {
                            $0.id ==
                                itemID
                        }
                    )
        else {

            print(
                "OPPORTUNITY SALE DATA NOT FOUND:",
                itemUniqueName
            )

            return nil
        }


        print(
            "OPPORTUNITY SALE CACHE HIT:",
            itemUniqueName
        )


        return OpportunitySaleSnapshot(
            salePrice:
                opportunity.salePrice,

            saleCityID:
                opportunity.saleCityID,

            salePriceHistoryDays:
                opportunity.salePriceHistoryDays,

            salePrices:
                opportunity.salePrices
        )
    }


    // MARK: - Clear

    func clear(
        server: AlbionServer
    ) {

        memoryEntries.removeValue(
            forKey:
                server.rawValue
        )


        let fileURL =
            cacheURL(
                server:
                    server
            )


        try? FileManager.default
            .removeItem(
                at:
                    fileURL
            )
    }


    // MARK: - File

    private func cacheURL(
        server: AlbionServer
    ) -> URL {

        cacheDirectory
            .appendingPathComponent(
                "opportunities_\(server.rawValue.lowercased()).json"
            )
    }


    private var cacheDirectory:
        URL {

        let applicationSupport =
            FileManager.default
                .urls(
                    for:
                        .applicationSupportDirectory,

                    in:
                        .userDomainMask
                )
                .first!


        return applicationSupport
            .appendingPathComponent(
                "OpportunityCache",
                isDirectory:
                    true
            )
    }


    private func createDirectoryIfNeeded()
        throws {

        try FileManager.default
            .createDirectory(
                at:
                    cacheDirectory,

                withIntermediateDirectories:
                    true
            )
    }
}


// MARK: - Payload

private struct OpportunityCachePayload:
    Codable {

    let schemaVersion:
        Int

    let generatedAt:
        String

    let rowCount:
        Int

    let opportunities:
        [Opportunity]

    let itemUniqueNamesByID:
        [String: String]
}
