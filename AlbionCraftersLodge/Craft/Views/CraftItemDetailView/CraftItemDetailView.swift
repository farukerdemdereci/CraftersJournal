//
//  CraftCalculatorView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import SwiftUI

struct CraftItemDetailView: View {
    
    @State private var viewModel: CraftItemDetailViewModel

    init(variant: ItemVariant) {
        _viewModel = State(initialValue: CraftItemDetailViewModel(variant: variant)
        )
    }

    var body: some View {
        ZStack {
            background

            ScrollView {
                VStack(alignment: .leading, spacing: 1) {
                    itemHeader

                    ParchmentDivider()
                        .padding(.horizontal)

                    CraftSettingsSection(viewModel: viewModel)

                    ParchmentDivider()
                        .padding(.horizontal)

                    RequiredResourcesSection(viewModel: viewModel)

                    ParchmentDivider()
                        .padding(.horizontal)

                    EstimatedCraftCostSection(viewModel: viewModel)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationTitle("Craft Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadMarketData()
        }
    }

    // MARK: - Header

    private var itemHeader: some View {
        HStack(spacing: 12) {
            AlbionItemImageView(uniqueName: viewModel.variant.uniqueName, size: 92)

            VStack(alignment: .leading, spacing: 6) {
                Text(viewModel.variant.displayName)
                    .font(
                        .system(size: 20, weight: .bold, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                Text(
                    "Tier \(viewModel.variant.tier) • Enchantment \(viewModel.variant.enchantment)"
                )
                .font(
                    .system(size: 16, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)

                Text(
                    viewModel.variant.category
                        .replacingOccurrences(of: "_", with: " ")
                        .capitalized
                )
                .font(
                    .system(size: 16, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }
        }
        .padding(.horizontal, 12)
    }

    // MARK: - Background

    private var background: some View {
        Image("parchment_craft_item_detail_background")
            .resizable()
            .ignoresSafeArea()
    }
}

#Preview {
    NavigationStack {
        CraftItemDetailView(variant: .mock)
    }
}
