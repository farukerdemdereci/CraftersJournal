//
//  CraftCalculatorEntryViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.09.2026.
//

import Foundation
import Observation

@Observable
final class CraftItemListViewModel {

    private let itemListService: ItemListServiceProtocol

    private(set) var variants: [ItemVariant] = []
    private(set) var state: ViewState = .idle

    init(
        itemListService: ItemListServiceProtocol = ItemListService()
    ) {
        self.itemListService = itemListService
    }

    func loadItems() {
        state = .loading

        do {
            let items = try itemListService.fetchItems()

            variants = ItemVariantMapper.createCraftableVariants(
                from: items
            )

            state = .loaded

        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
