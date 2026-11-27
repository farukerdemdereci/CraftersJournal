//
//  MockItemListService.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 27.11.2026.
//

import Foundation
@testable import AlbionCraftersLodge

final class MockItemListService: ItemListServiceProtocol {
    
    private let result: Result<CraftableItemsData, Error>// <Success, Failure>
    
    init(result: Result<CraftableItemsData, Error>) {
        self.result = result
    }
    
    func fetchData() throws -> CraftableItemsData {
        try result.get()
    }
}
