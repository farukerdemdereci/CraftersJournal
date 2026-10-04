//
//  ItemListService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation

final class ItemListService: ItemListServiceProtocol {

    private struct ItemFile: Decodable {
        let items: [Item]
    }

    func fetchItems() throws -> [Item] {
        guard let url = Bundle.main.url(
            forResource: "items",
            withExtension: "json"
        ) else {
            throw ItemListServiceError.fileNotFound
        }

        let data = try Data(contentsOf: url)

        let itemFile = try JSONDecoder().decode(
            ItemFile.self,
            from: data
        )

        return itemFile.items
    }
}

enum ItemListServiceError: Error {
    case fileNotFound
}
