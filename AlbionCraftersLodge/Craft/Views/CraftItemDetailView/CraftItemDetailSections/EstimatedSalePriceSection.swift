//
//  MinimumSalePriceSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 30.09.2026.
//

import Foundation
import SwiftUI

struct EstimatedSalePriceSection: View {

    let viewModel: CraftItemDetailViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Estimated Sale Price")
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

            if !viewModel.isLoadingPrices && viewModel.minimumSalePrice <= 0 {
                Text("No Market Data")
                    .font(
                        .system(size: 14, design: .serif)
                    )
                    .foregroundStyle(AppColors.secondaryTextColor)

            } else {
                HStack {
                    if let historyDays = viewModel.salePriceHistoryDays {
                        Text("Based on \(historyDays) Days")
                            .font(
                                .system(size: 16, weight: .semibold, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)
                    }

                    Spacer()

                    if viewModel.minimumSalePrice > 0 {
                        HStack(spacing: 6) {
                            Image("silver")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 18, height: 18)

                            Text(
                                formatNumber(viewModel.minimumSalePrice)
                            )
                            .font(
                                .system(size: 18, weight: .semibold, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)
                        }
                    }
                }

                sectionDivider

                ForEach(
                    Array(viewModel.minimumSalePricesByCity.enumerated()),
                    id: \.element.id
                ) { index, cityPrice in

                    HStack {
                        Text(cityPrice.city)
                            .font(
                                .system(size: 15, weight: .medium, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)

                        Spacer()

                        HStack(spacing: 6) {
                            Image("silver")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 15, height: 15)

                            Text(
                                formatNumber(cityPrice.price)
                            )
                            .font(
                                .system(size: 15, weight: .semibold, design: .serif)
                            )
                            .foregroundStyle(AppColors.textColor)
                        }
                    }

                    if index < viewModel.minimumSalePricesByCity.count - 1 {
                        Divider()
                            .overlay(
                                AppColors.secondaryTextColor.opacity(0.35)
                            )
                    }
                }
            }
        }
        .padding(.horizontal, 28)
        .padding(.top, 32)
        .padding(.bottom, 32)
        .frame(
            maxWidth: .infinity,
            minHeight: 150,
            alignment: .topLeading
        )
        .background {
            cardBackground
        }
    }

    // MARK: - Background

    private var cardBackground: some View {
        Image("parchment_card_1")
            .resizable()
    }

    // MARK: - Divider

    private var sectionDivider: some View {
        Rectangle()
            .fill(
                AppColors.textColor.opacity(0.40)
            )
            .frame(height: 1)
    }

    // MARK: - Formatting

    private func formatNumber(_ value: Int) -> String {
        value.formatted(
            .number.grouping(.automatic)
        )
    }
}

#Preview {
    EstimatedSalePriceSection(
        viewModel: CraftItemDetailViewModel(
            previewVariant: .mock
        )
    )
    .padding()
}
