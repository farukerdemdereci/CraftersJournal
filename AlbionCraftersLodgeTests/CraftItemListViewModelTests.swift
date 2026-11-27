//
//  CraftItemListViewModelTests.swift
//  AlbionCraftersLodgeTests
//
//  Created by Faruk on 27.11.2026.
//

import Testing
@testable import AlbionCraftersLodge

@MainActor
struct CraftItemListViewModelTests {

    @Test
    func initialVariantsShouldBeEmpty() {
        // Arrange
        let service = MockItemListService(
            result: .failure(ItemListServiceError.fileNotFound)
        )

        // Act
        let viewModel = CraftItemListViewModel(
            itemListService: service
        )

        // Assert
        #expect(viewModel.variants.isEmpty)
        #expect(viewModel.viewState == .idle)
    }
    
    @Test
    func loadItemsFailureShouldSetErrorState() {
        // Arrange
        let service = MockItemListService(
            result: .failure(ItemListServiceError.fileNotFound)
        )

        let viewModel = CraftItemListViewModel(
            itemListService: service
        )

        // Act
        viewModel.loadItems()

        // Assert
        #expect(viewModel.variants.isEmpty)

        if case .error(let message) = viewModel.viewState {
            #expect(!message.isEmpty)
        } else {
            Issue.record("Expected state: .error, actual state: \(viewModel.viewState)")
        }
    }
    
    @Test
    func loadItemsWithEmptyDataShouldSetLoadedState() {
        let mockData = CraftableItemsData(
            weapons: [], armor: [], gatheringGear: [], food: [],
            potions: [], offhands: [], bags: [], capes: [],
            tools: [], refining: [], journals: []
        )
        
        let service = MockItemListService(
            result: .success(mockData)
        )
        
        let viewModel = CraftItemListViewModel(
            itemListService: service
        )
        
        viewModel.loadItems()
        
        #expect(viewModel.variants.isEmpty)
        #expect(viewModel.viewState == .loaded)
    }
    
    @Test
    func loadItemsSuccessShouldCreateExpectedVariants() {
        let mockWeapon = ItemFixtures.makeSword(category: "sword")
        let mockData = ItemFixtures.makeData(
            weapons: [mockWeapon]
        )
        
        let service = MockItemListService(
            result: .success(mockData)
        )
        
        let viewModel = CraftItemListViewModel(
            itemListService: service)
        
        viewModel.loadItems()
        
        #expect(viewModel.variants.count == 3)
        #expect(viewModel.viewState == .loaded)
        
        let enchantments = viewModel.variants.map { $0.enchantment }
        #expect(enchantments == [0, 1, 2])
        
        let uniqueNames = viewModel.variants.map { $0.uniqueName }
        #expect(uniqueNames == [
            "T4_MAIN_SWORD",
            "T4_MAIN_SWORD@1",
            "T4_MAIN_SWORD@2"
        ])
    }
}
