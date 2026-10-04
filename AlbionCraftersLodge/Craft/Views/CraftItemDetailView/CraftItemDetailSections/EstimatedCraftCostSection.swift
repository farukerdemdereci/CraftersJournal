//
//  EstimatedCraftCostSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.09.2026.
//

import Foundation
import SwiftUI

struct EstimatedCraftCostSection: View {

    let viewModel: CraftItemDetailViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Estimated Craft Cost")
                    .font(
                        .system(size: 20, weight: .bold, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                Spacer()

                if viewModel.isLoadingPrices {
                    ProgressView()
                        .tint(AppColors.textColor)
                }
            }

            if !viewModel.isLoadingPrices {
                if viewModel.result.resourceCosts.isEmpty {

                    Text("Market price not found.")
                        .font(
                            .system(size: 14, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)

                } else {
                    ForEach(viewModel.result.resourceCosts) { resource in
                        costRow(resource)
                    }

                    HStack {
                        Text("Total")
                            .font(
                                .system(size: 16, weight: .semibold, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)

                        Spacer()

                        Text(
                            formatNumber(viewModel.result.totalCraftCost)
                        )
                        .font(
                            .system(size: 18, weight: .bold, design: .serif)
                        )
                        .foregroundStyle(AppColors.textColor)
                    }
                }
            }
        }
        .frame(
            maxWidth: .infinity,
            minHeight: 150,
            alignment: .topLeading
        )
        .padding(.horizontal, 28)
        .padding(.top, 32)
        .padding(.bottom, 32)
        .background {
            cardBackground
        }
    }

    // MARK: - Cost Row

    private func costRow(_ resource: CraftResourceCost) -> some View {
        VStack {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(resource.displayName ?? resource.resourceID)
                        .font(
                            .system(size: 16, weight: .semibold, design: .serif)
                        )
                        .foregroundStyle(AppColors.textColor)

                    Text(resource.city)
                        .font(
                            .system(size: 12, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 8) {
                    Text(
                        formatNumber(resource.totalCost)
                    )
                    .font(
                        .system(size: 16, weight: .semibold, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                    Text("\(formatNumber(resource.unitPrice)) / unit")
                        .font(
                            .system(size: 12, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)
                }
            }

            settingsDivider
        }
    }

    private var cardBackground: some View {
        Image("parchment_card_1")
            .resizable()
    }

    // MARK: - Formatting

    private func formatNumber(_ value: Int) -> String {
        value.formatted(
            .number.grouping(.automatic)
        )
    }

    private var settingsDivider: some View {
        Rectangle()
            .fill(
                AppColors.textColor.opacity(0.40)
            )
            .frame(height: 1)
    }
}

#Preview {
    EstimatedCraftCostSection(
        viewModel: CraftItemDetailViewModel(
            previewVariant: .mock
        )
    )
    .padding()
}
