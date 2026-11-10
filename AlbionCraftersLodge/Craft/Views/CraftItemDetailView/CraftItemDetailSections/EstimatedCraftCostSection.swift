//
//  EstimatedCraftCostSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.09.2026.
//

import Foundation
import SwiftUI

struct EstimatedCraftCostSection: View {

    // MARK: - State

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Dependencies

    private let viewModel:
        CraftItemDetailViewModel


    // MARK: - Init

    init(
        viewModel:
            CraftItemDetailViewModel
    ) {
        self.viewModel =
            viewModel
    }


    // MARK: - Computed Properties

    private var estimatedCraftCost:
        EstimatedCraftCost? {

        viewModel
            .craftDetail?
            .estimatedCraftCost
    }


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            header

            content
        }
        .frame(
            maxWidth: .infinity,
            minHeight: 150,
            alignment: .topLeading
        )
        .padding(
            .horizontal,
            28
        )
        .padding(
            .vertical,
            32
        )
        .background {
            cardBackground
        }
    }


    // MARK: - Views

    private var header:
        some View {

        HStack {

            Text(
                "Estimated Craft Cost"
            )
            .font(
                .system(
                    size: 20,
                    weight: .bold,
                    design: .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Spacer()
        }
    }


    @ViewBuilder
    private var content:
        some View {

        switch viewModel.viewState {

        case .idle:

            EmptyView()


        case .loading:

            InlineLoadingView()


        case .loaded:

            if
                let estimatedCraftCost,
                !estimatedCraftCost
                    .resources
                    .isEmpty
            {

                ForEach(
                    estimatedCraftCost.resources
                ) { resource in

                    costRow(
                        resource
                    )
                }


                totalRow(
                    totalCost:
                        estimatedCraftCost
                            .totalCost
                )

            } else {

                unavailableText
            }


        case .error:

            unavailableText
        }
    }


    private func totalRow(
        totalCost: Int?
    ) -> some View {

        HStack {

            Text("Total")
                .font(
                    .system(
                        size: 16,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )


            Spacer()


            if let totalCost {

                Text(
                    verbatim:
                        formatNumber(
                            totalCost
                        )
                )
                .font(
                    .system(
                        size: 18,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )

            } else {

                Text(
                    "No Market Data"
                )
                .font(
                    .system(
                        size: 14,
                        weight: .semibold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }
        }
    }


    private var unavailableText:
        some View {

        Text(
            "Market price not found."
        )
        .font(
            .system(
                size: 14,
                design: .serif
            )
        )
        .foregroundStyle(
            AppColors.secondaryTextColor
        )
    }


    private var settingsDivider:
        some View {

        Rectangle()
            .fill(
                AppColors.textColor
                    .opacity(0.40)
            )
            .frame(
                height: 1
            )
    }


    private var cardBackground:
        some View {

        Image(
            "parchment_card_1"
        )
        .resizable()
    }


    // MARK: - Private Methods

    private func costRow(
        _ resource:
            CraftResourceCost
    ) -> some View {

        VStack(
            spacing: 10
        ) {

            HStack(
                alignment: .top
            ) {

                VStack(
                    alignment: .leading,
                    spacing: 4
                ) {

                    // Item Language
                    Text(
                        verbatim:
                            displayName(
                                for: resource
                            )
                    )
                    .font(
                        .system(
                            size: 16,
                            weight: .semibold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )


                    if let city =
                        resource.city {

                        // Proper name / backend data
                        Text(
                            verbatim:
                                city
                        )
                        .font(
                            .system(
                                size: 12,
                                weight: .medium,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.secondaryTextColor
                        )
                    }
                }


                Spacer()


                VStack(
                    alignment: .trailing,
                    spacing: 8
                ) {

                    if let totalPrice =
                        resource.totalPrice {

                        Text(
                            verbatim:
                                formatNumber(
                                    totalPrice
                                )
                        )
                        .font(
                            .system(
                                size: 16,
                                weight: .semibold,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.textColor
                        )

                    } else {

                        Text(
                            verbatim: "-"
                        )
                        .font(
                            .system(
                                size: 16,
                                weight: .semibold,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.secondaryTextColor
                        )
                    }


                    if let unitPrice =
                        resource.unitPrice {

                        Text(
                            "\(formatNumber(unitPrice)) / unit"
                        )
                        .font(
                            .system(
                                size: 12,
                                design: .serif
                            )
                        )
                        .foregroundStyle(
                            AppColors.secondaryTextColor
                        )
                    }
                }
            }


            settingsDivider
        }
    }


    private func formatNumber(
        _ value: Int
    ) -> String {

        value.formatted(
            .number
                .grouping(
                    .automatic
                )
        )
    }


    private func displayName(
        for resource:
            CraftResourceCost
    ) -> String {

        let fallback =
            viewModel
                .requiredResources
                .first {
                    $0.uniqueName ==
                        resource.uniqueName
                }?
                .displayName
            ?? resource.uniqueName


        return ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    resource.uniqueName,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    fallback
            )
    }
}


#if DEBUG

#Preview {

    EstimatedCraftCostSection(
        viewModel:
            .preview
    )
    .padding()
}

#endif
