//
//  ItemListService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation

final class ItemListService: ItemListServiceProtocol {

    func fetchData() throws -> CraftableItemsData {

        guard let url = Bundle.main.url(forResource: "items", withExtension: "json") else {
            throw ItemListServiceError.fileNotFound
        }

        let data = try Data(contentsOf: url)

        return try JSONDecoder().decode(CraftableItemsData.self, from: data)
    }
}


enum ItemListServiceError: Error {
    case fileNotFound
}
