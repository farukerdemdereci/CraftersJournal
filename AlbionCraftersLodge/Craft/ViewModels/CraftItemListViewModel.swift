//
//  CraftCalculatorEntryViewModel.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 13.09.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class CraftItemListViewModel {

    // MARK: - Dependencies

    private let itemListService:
        ItemListServiceProtocol


    // MARK: - Properties

    private(set) var variants:
        [ItemVariant] = []


    // MARK: - State

    private(set) var viewState:
        ViewState = .idle


    // MARK: - Init

    init(
        itemListService:
            ItemListServiceProtocol =
            ItemListService()
    ) {

        self.itemListService =
            itemListService
    }


    // MARK: - Public Methods

    func loadItems() {

        viewState =
            .loading


        do {

            let data =
                try itemListService
                    .fetchData()


            variants =
                ItemVariantMapper
                    .createCraftableVariants(
                        from:
                            data.items
                    )


            viewState =
                .loaded

        } catch {

            variants =
                []


            viewState =
                .error(
                    error.localizedDescription
                )
        }
    }
}
