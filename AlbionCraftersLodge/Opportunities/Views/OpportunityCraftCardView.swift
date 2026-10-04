//
//  CraftOpportunityCardView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct OpportunityCraftCardView: View {

    let opportunity: CraftOpportunity

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            cardHeader
            ParchmentDivider()

            priceSection
            ParchmentDivider()

            footerSection
        }
        .padding(.horizontal, 24)
        .padding(.top, 24)
        .padding(.bottom, 24)
        .background {
            cardBackground
        }
        .shadow(
            color: .black.opacity(0.20),
            radius: 3,
            y: 3
        )
    }

    // MARK: - Header

    private var cardHeader: some View {
        HStack(spacing: 8) {
            AlbionItemImageView(uniqueName: opportunity.variant.uniqueName, size: 72)

            VStack(alignment: .leading, spacing: 6) {
                Text(opportunity.variant.displayName)
                    .font(
                        .system(size: 18, weight: .bold, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text("Tier \(opportunity.variant.tier)")

                    if opportunity.variant.enchantment > 0 {
                        Text("•")

                        Text("Enchantment \(opportunity.variant.enchantment)"
                        )
                    }
                }
                .font(
                    .system(size: 13, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(
                    .system(size: 16, weight: .semibold)
                )
                .foregroundStyle(
                    AppColors.textColor.opacity(0.80)
                )
        }
    }

    // MARK: - Prices

    private var priceSection: some View {
        VStack(spacing: 8) {
            priceRow(title: "Craft Cost", value: opportunity.craftCost)

            priceRow(title: "Minimum Sale Price", value: opportunity.goodAverageSalePrice)

            HStack {
                Text("Profit")
                    .font(
                        .system(size: 15, weight: .medium, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                Spacer()

                Text(
                    formatProfit(opportunity.profit)
                )
                .font(
                    .system(size: 16, weight: .bold, design: .serif)
                )
                .foregroundStyle(
                    opportunity.profit >= 0
                        ? AppColors.profitColor
                        : AppColors.lossColor
                )
            }

            HStack {
                Text("From Sale")
                    .font(
                        .system(size: 12, design: .serif)
                    )
                    .foregroundStyle(AppColors.secondaryTextColor)

                Spacer()

                Text(
                    formatProfit(
                        opportunity.goodAverageSalePrice -
                        opportunity.craftCost
                    )
                )
                .font(
                    .system(size: 12, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }

            HStack {
                Text("From Return")
                    .font(
                        .system(size: 12, design: .serif)
                    )
                    .foregroundStyle(AppColors.secondaryTextColor)

                Spacer()

                Text(
                    formatProfit(opportunity.resourceReturnValue)
                )
                .font(
                    .system(size: 12, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }

            HStack {
                Text("Margin")
                    .font(
                        .system(size: 12, design: .serif)
                    )
                    .foregroundStyle(AppColors.secondaryTextColor)

                Spacer()

                Text(
                    String(format: "%.1f%%", opportunity.profitMargin)
                )
                .font(
                    .system(size: 12, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
            }
        }
    }

    private func priceRow(title: String, value: Int) -> some View {
        HStack {
            Text(title)
                .font(
                    .system(size: 15, weight: .medium, design: .serif)
                )
                .foregroundStyle(AppColors.textColor)

            Spacer()

            HStack(spacing: 6) {
                Image("silver")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)

                Text(
                    formatNumber(value)
                )
                .font(
                    .system(size: 16, weight: .semibold, design: .serif)
                )
                .foregroundStyle(AppColors.textColor)
            }
        }
    }

    // MARK: - Footer

    private var footerSection: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Liquidity")
                    .font(
                        .system(size: 15, weight: .medium, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                Spacer()

                Text(opportunity.liquidity.level.title)
                    .font(
                        .system(size: 16, weight: .bold, design: .serif)
                    )
                    .foregroundStyle(liquidityColor)
            }

            if let historyDays = opportunity.liquidity.historyDays {
                HStack {
                    Text("Based on")
                        .font(
                            .system(size: 12, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)

                    Spacer()

                    Text("Last \(historyDays) Days")
                        .font(
                            .system(size: 12, weight: .medium, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)
                }
            }
        }
        .padding(.horizontal, 8)
    }
    
    private var liquidityColor: Color {
        switch opportunity.liquidity.level {
        case .veryHigh:
            return AppColors.profitColor
        case .high:
            return AppColors.liquidityHigh
        case .normal:
            return AppColors.liquidityNormal
        case .low:
            return AppColors.liquidityLow
        case .veryLow:
            return AppColors.lossColor
        case .unknown:
            return AppColors.secondaryTextColor
        }
    }

    // MARK: - Background

    private var cardBackground: some View {
        Image("parchment_card_2")
            .resizable()
    }

    // MARK: - Formatting

    private func formatProfit(_ value: Int) -> String {
        let sign = value >= 0 ? "+" : ""

        return "\(sign)\(formatNumber(value))"
    }

    private func formatNumber(_ value: Int) -> String {
        value.formatted(
            .number.grouping(.automatic)
        )
    }
}

#Preview {
    OpportunityCraftCardView(opportunity: .mock)
    .padding()
}
