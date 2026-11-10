//
//  RequiredResourcesSection.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 25.09.2026.
//

import Foundation
import SwiftUI

struct RequiredResourcesSection: View {

    // MARK: - Dependencies

    private let viewModel:
        CraftItemDetailViewModel


    // MARK: - State

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Init

    init(
        viewModel:
            CraftItemDetailViewModel
    ) {
        self.viewModel =
            viewModel
    }


    // MARK: - Body

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 12
        ) {

            header

            resourcesContent


            if let journalResult =
                viewModel.journalResult {

                journalRow(
                    journalResult
                )
            }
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
                "Required Resources"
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
    private var resourcesContent:
        some View {

        switch viewModel.viewState {

        case .idle:

            EmptyView()


        case .loading:

            InlineLoadingView()


        case .loaded:

            if
                viewModel
                    .requiredResources
                    .isEmpty
            {

                unavailableText

            } else {

                ForEach(
                    viewModel
                        .requiredResources
                ) { resource in

                    resourceRow(
                        resource
                    )
                }
            }


        case .error:

            unavailableText
        }
    }


    private var unavailableText:
        some View {

        Text(
            "No resources found for this recipe."
        )
        .font(
            .system(
                size: 14,
                design: .serif
            )
        )
        .foregroundStyle(
            AppColors
                .secondaryTextColor
        )
    }


    private var cardBackground:
        some View {

        Image(
            "parchment_card_2"
        )
        .resizable()
    }


    // MARK: - Resource Row

    private func resourceRow(
        _ resource:
            RequiredResource
    ) -> some View {

        VStack(
            spacing: 8
        ) {

            HStack(
                spacing: 8
            ) {

                AlbionItemImageView(
                    uniqueName:
                        resource.uniqueName,
                    size: 48
                )


                VStack(
                    alignment: .leading,
                    spacing: 4
                ) {

                    // Item Language
                    Text(
                        verbatim:
                            localizedItemName(
                                uniqueName:
                                    resource
                                        .uniqueName,
                                fallback:
                                    resource
                                        .displayName
                                    ?? resource
                                        .uniqueName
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


                    HStack(
                        spacing: 6
                    ) {

                        if let tier =
                            resource.tier {

                            Text(
                                "Tier \(tier)"
                            )
                        }
                    }
                    .font(
                        .system(
                            size: 12,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors
                            .secondaryTextColor
                    )
                }


                Spacer()


                VStack(
                    alignment: .trailing,
                    spacing: 4
                ) {

                    Text(
                        verbatim:
                            formatNumber(
                                resource
                                    .requiredAmount
                            )
                    )
                    .font(
                        .system(
                            size: 18,
                            weight: .semibold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )


                    Text(
                        "Required"
                    )
                    .font(
                        .system(
                            size: 12,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors
                            .secondaryTextColor
                    )
                }
            }


            ParchmentDivider()
        }
    }


    // MARK: - Journal Row

    @ViewBuilder
    private func journalRow(
        _ journalResult:
            JournalCalculationResult
    ) -> some View {

        if let journal =
            viewModel.journal {

            let requiredJournals =
                journalResult.fullJournals
                + (
                    journalResult
                        .remainingProgress > 0
                    ? 1
                    : 0
                )


            HStack(
                spacing: 8
            ) {

                AlbionItemImageView(
                    uniqueName:
                        journal.uniqueName,
                    size: 48
                )


                // Item Language
                Text(
                    verbatim:
                        localizedItemName(
                            uniqueName:
                                journal.uniqueName,
                            fallback:
                                journal.displayName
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


                Spacer()


                VStack(
                    alignment: .trailing,
                    spacing: 4
                ) {

                    Text(
                        verbatim:
                            formatNumber(
                                requiredJournals
                            )
                    )
                    .font(
                        .system(
                            size: 18,
                            weight: .semibold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )


                    Text(
                        "Optional"
                    )
                    .font(
                        .system(
                            size: 12,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors
                            .secondaryTextColor
                    )
                }
            }
        }
    }


    // MARK: - Localization

    private func localizedItemName(
        uniqueName: String,
        fallback: String
    ) -> String {

        ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    uniqueName,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    fallback
            )
    }


    // MARK: - Formatting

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
}


#if DEBUG

#Preview {

    RequiredResourcesSection(
        viewModel:
            .preview
    )
    .padding()
}

#endif
