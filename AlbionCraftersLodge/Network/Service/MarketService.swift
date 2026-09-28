//
//  MarketService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.08.2026.
//

import Foundation

final class MarketService: MarketServiceProtocol {

    func fetchPrices(for uniqueNames: [String]) async throws -> [MarketPrice] {
        let batches = createBatches(from: uniqueNames)

        print("Batch count: \(batches.count)")

        var allPrices: [MarketPrice] = []

        for batch in batches {
            let prices = try await fetchBatch(batch)
            allPrices.append(contentsOf: prices)
        }

        return allPrices.filter { price in
            price.sellPriceMin > 0
        }
    }

    func fetchBatch(_ uniqueNames: [String]) async throws -> [MarketPrice] {
        let items = uniqueNames.joined(separator: ",")

        guard let encodedItems = items.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) else {
            throw NetworkError.invalidURL
        }

        guard let url = URL(string: "\(APIConstants.baseURL)\(encodedItems)\(APIConstants.priceSuffix)") else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            print("status:", httpResponse.statusCode)

            if httpResponse.statusCode == 429 {
                throw NetworkError.rateLimited
            }

            throw NetworkError.serverError
        }

        return try JSONDecoder().decode([MarketPrice].self, from: data)
    }

    func createBatches(from uniqueNames: [String]) -> [[String]] {
        var batches: [[String]] = []
        var currentBatch: [String] = []

        for uniqueName in uniqueNames {
            let candidateBatch = currentBatch + [uniqueName]
            let items = candidateBatch.joined(separator: ",")

            guard let encodedItems = items.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) else {
                continue
            }

            let urlLength = APIConstants.baseURL.count + encodedItems.count + APIConstants.priceSuffix.count

            if urlLength > APIConstants.maxURLLength {
                if !currentBatch.isEmpty {
                    batches.append(currentBatch)
                }

                currentBatch = [uniqueName]

            } else {
                currentBatch = candidateBatch
            }
        }

        if !currentBatch.isEmpty {
            batches.append(currentBatch)
        }

        return batches
    }

    // MARK: - History

    func fetchHistory(
        for itemIDs: [String],
        locations: [String],
        qualities: [Int],
        days: Int
    ) async throws -> [MarketHistoryResponse] {

        let batches = createHistoryBatches(
            from: itemIDs,
            locations: locations,
            qualities: qualities,
            days: days
        )

        var allHistory: [MarketHistoryResponse] = []

        for batch in batches {
            let history = try await fetchHistoryBatch(
                batch,
                locations: locations,
                qualities: qualities,
                days: days
            )

            allHistory.append(contentsOf: history)
        }

        return allHistory
    }

    private func fetchHistoryBatch(
        _ itemIDs: [String],
        locations: [String],
        qualities: [Int],
        days: Int
    ) async throws -> [MarketHistoryResponse] {

        let items = itemIDs.joined(separator: ",")

        guard let encodedItems = items.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) else {
            throw NetworkError.invalidURL
        }

        let dates = historyDates(days: days)

        var components = URLComponents(
            string: "\(APIConstants.historyBaseURL)\(encodedItems).json"
        )

        components?.queryItems = [
            URLQueryItem(
                name: "locations",
                value: locations.joined(separator: ",")
            ),
            URLQueryItem(
                name: "qualities",
                value: qualities.map(String.init).joined(separator: ",")
            ),
            URLQueryItem(
                name: "date",
                value: dates.start
            ),
            URLQueryItem(
                name: "end_date",
                value: dates.end
            ),
            URLQueryItem(
                name: "time-scale",
                value: "24"
            )
        ]

        guard let url = components?.url else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            print("history status:", httpResponse.statusCode)

            if httpResponse.statusCode == 429 {
                throw NetworkError.rateLimited
            }

            throw NetworkError.serverError
        }

        return try JSONDecoder().decode(
            [MarketHistoryResponse].self,
            from: data
        )
    }

    private func createHistoryBatches(
        from itemIDs: [String],
        locations: [String],
        qualities: [Int],
        days: Int
    ) -> [[String]] {

        var batches: [[String]] = []
        var currentBatch: [String] = []

        for itemID in itemIDs {
            let candidateBatch = currentBatch + [itemID]

            if historyURLLength(
                itemIDs: candidateBatch,
                locations: locations,
                qualities: qualities,
                days: days
            ) > APIConstants.maxURLLength {

                if !currentBatch.isEmpty {
                    batches.append(currentBatch)
                }

                currentBatch = [itemID]

            } else {
                currentBatch = candidateBatch
            }
        }

        if !currentBatch.isEmpty {
            batches.append(currentBatch)
        }

        return batches
    }

    private func historyURLLength(
        itemIDs: [String],
        locations: [String],
        qualities: [Int],
        days: Int
    ) -> Int {

        let items = itemIDs.joined(separator: ",")
        let dates = historyDates(days: days)

        var components = URLComponents(
            string: "\(APIConstants.historyBaseURL)\(items).json"
        )

        components?.queryItems = [
            URLQueryItem(
                name: "locations",
                value: locations.joined(separator: ",")
            ),
            URLQueryItem(
                name: "qualities",
                value: qualities.map(String.init).joined(separator: ",")
            ),
            URLQueryItem(
                name: "date",
                value: dates.start
            ),
            URLQueryItem(
                name: "end_date",
                value: dates.end
            ),
            URLQueryItem(
                name: "time-scale",
                value: "24"
            )
        ]

        return components?.url?.absoluteString.count ?? Int.max
    }

    private func historyDates(days: Int) -> (start: String, end: String) {
        let endDate = Date()

        let startDate = Calendar.current.date(
            byAdding: .day,
            value: -days,
            to: endDate
        ) ?? endDate

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"

        return (
            start: formatter.string(from: startDate),
            end: formatter.string(from: endDate)
        )
    }
    
    // MARK: - Daily Production Bonus

    func fetchDailyProductionBonuses() async throws -> [String] {

        guard let url = URL(
            string: APIConstants.festivitiesURL
        ) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard 200..<300 ~= httpResponse.statusCode else {
            print("festivities status:", httpResponse.statusCode)

            if httpResponse.statusCode == 429 {
                throw NetworkError.rateLimited
            }

            throw NetworkError.serverError
        }

        let responseModel = try JSONDecoder().decode(
            FestivitiesResponse.self,
            from: data
        )

        return responseModel.events
            .filter {
                $0.kind == 2
            }
            .map {
                $0.uniqueName
            }
    }

    private struct FestivitiesResponse: Decodable {

        let events: [Event]

        enum CodingKeys: String, CodingKey {
            case events = "Events"
        }
    }

    private struct Event: Decodable {

        let kind: Int
        let uniqueName: String

        enum CodingKeys: String, CodingKey {
            case kind = "Kind"
            case uniqueName = "UniqueName"
        }
    }
}
