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
        _viewModel = State(
            initialValue: CraftItemDetailViewModel(
                variant: variant
            )
        )
    }

    var body: some View {
        ZStack {
            background

            ScrollView {
                VStack(alignment: .leading, spacing: 1) {
                    itemHeader

                    sectionDivider

                    CraftSettingsSection(viewModel: viewModel)

                    sectionDivider

                    RequiredResourcesSection(viewModel: viewModel)

                    sectionDivider

                    EstimatedCraftCostSection(viewModel: viewModel)

                    sectionDivider

                    EstimatedSalePriceSection(viewModel: viewModel)

                    if let easterEggType {
                        sectionDivider

                        NavigationLink {
                            CraftEasterEggView(
                                type: easterEggType
                            )
                        } label: {
                            Text("???")
                                .font(
                                    .system(
                                        size: 18,
                                        weight: .bold,
                                        design: .serif
                                    )
                                )
                                .foregroundStyle(AppColors.textColor)
                                .frame(maxWidth: .infinity)
                                .frame(height: 64)
                                .background {
                                    Image("s")
                                        .resizable()
                                }
                                .shadow(
                                    color: Color.black.opacity(0.30),
                                    radius: 4,
                                    x: 2,
                                    y: 2
                                )
                        }
                        .buttonStyle(.plain)
                    }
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

    // MARK: - Easter Egg

    private var easterEggType: CraftEasterEggType? {
        CraftEasterEggType.resolve(
            variant: viewModel.variant,
            quantity: viewModel.quantity
        )
    }

    // MARK: - Header

    private var itemHeader: some View {
        HStack(spacing: 12) {
            AlbionItemImageView(
                uniqueName: viewModel.variant.uniqueName,
                size: 92
            )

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

    private var sectionDivider: some View {
        ParchmentDivider()
            .padding(.horizontal)
            .padding(.vertical, 4)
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
        CraftItemDetailView(
            variant: .mock
        )
    }
}
