//
//  ItemListServiceProtocol.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.08.2026.
//

import Foundation

protocol ItemListServiceProtocol {
    func fetchData() throws -> CraftableItemsData
}
