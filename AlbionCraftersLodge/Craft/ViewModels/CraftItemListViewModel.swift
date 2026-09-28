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

            variants = items
                .filter {
                    AllowedCategories.values.contains($0.category) &&
                    !$0.uniqueName.contains("_ARTEFACT_") &&
                    !$0.uniqueName.hasSuffix("_BP") &&
                    !$0.uniqueName.hasPrefix("UNIQUE_")
                }
                .flatMap {
                    ItemVariantMapper.createVariants($0)
                }
                .filter {
                    !$0.recipes.isEmpty
                }

            state = .loaded

        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
