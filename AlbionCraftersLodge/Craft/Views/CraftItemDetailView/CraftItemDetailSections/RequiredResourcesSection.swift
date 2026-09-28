//
//  RequiredResourcesSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.09.2026.
//

import Foundation
import SwiftUI

struct RequiredResourcesSection: View {

    let viewModel: CraftItemDetailViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Required Resources")
                .font(
                    .system(size: 20, weight: .bold, design: .serif)
                )
                .foregroundStyle(AppColors.textColor)

            ForEach(viewModel.result.resources) { resource in
                resourceRow(resource)
            }
        }
        .padding(.horizontal, 28)
        .padding(.top, 32)
        .padding(.bottom, 32)
        .background {
            cardBackground
        }
    }

    // MARK: - Resource Row

    private func resourceRow(_ resource: CraftResourceRequirement) -> some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                AlbionItemImageView(uniqueName: resource.resourceID, size: 48)

                VStack(alignment: .leading, spacing: 4) {
                    Text(resource.displayName)
                        .font(
                            .system(size: 16, weight: .semibold, design: .serif)
                        )
                        .foregroundStyle(AppColors.textColor)

                    Text(
                        "Base: \(formatNumber(resource.baseAmount))"
                    )
                    .font(
                        .system(size: 12, design: .serif)
                    )
                    .foregroundStyle(AppColors.secondaryTextColor)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(
                        formatNumber(resource.requiredAmount)
                    )
                    .font(
                        .system(size: 18, weight: .semibold, design: .serif)
                    )
                    .foregroundStyle(AppColors.textColor)

                    Text("Required")
                        .font(
                            .system(size: 12, design: .serif)
                        )
                        .foregroundStyle(AppColors.secondaryTextColor)
                }
            }

            ParchmentDivider()
        }
    }

    // MARK: - Background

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
}

#Preview {
    RequiredResourcesSection(
        viewModel: CraftItemDetailViewModel(
            previewVariant: .mock
        )
    )
    .padding()
}
