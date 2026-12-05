//
//  ItemListService.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation

final class ItemListService: ItemListServiceProtocol {
    
    private var cachedData: CraftableItemsData?

    func fetchData() throws -> CraftableItemsData {
        
        if let cachedData {
            #if DEBUG
            print("ItemListService: Cache HIT", ObjectIdentifier(self))
            #endif

            return cachedData
        }
        #if DEBUG
        print("ItemListService: Cache MISS", ObjectIdentifier(self))
        #endif
        
        guard let url = Bundle.main.url(forResource: "items", withExtension: "json") else {
            throw ItemListServiceError.fileNotFound
        }

        let data = try Data(contentsOf: url)

        let decoded = try JSONDecoder().decode(CraftableItemsData.self, from: data)
        
        cachedData = decoded
        return decoded
    }
}

enum ItemListServiceError: Error {
    case fileNotFound
}
