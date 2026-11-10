//
//  CraftCalculatorView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.
//

import Foundation
import SwiftUI

struct CraftItemDetailView: View {

    // MARK: - State

    @State
    private var viewModel:
        CraftItemDetailViewModel

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue


    // MARK: - Init

    init(
        viewModel:
            CraftItemDetailViewModel
    ) {

        _viewModel =
            State(
                initialValue:
                    viewModel
            )
    }


    // MARK: - Body

    var body: some View {

        GeometryReader { _ in

            ZStack {

                background

                VStack(
                    spacing: 0
                ) {

                    ScrollView {

                        VStack(
                            alignment:
                                .leading,
                            spacing: 1
                        ) {

                            itemHeader

                            sectionDivider

                            CraftSettingsSection(
                                viewModel:
                                    viewModel
                            )

                            sectionDivider

                            RequiredResourcesSection(
                                viewModel:
                                    viewModel
                            )

                            sectionDivider

                            EstimatedCraftCostSection(
                                viewModel:
                                    viewModel
                            )

                            sectionDivider

                            EstimatedSalePriceSection(
                                viewModel:
                                    viewModel
                            )

                            if let easterEggType {

                                sectionDivider

                                easterEggButton(
                                    type:
                                        easterEggType
                                )
                            }
                        }
                        .padding(
                            .horizontal,
                            12
                        )
                        .padding(
                            .vertical,
                            10
                        )
                    }
                    .frame(
                        maxWidth:
                            .infinity,
                        maxHeight:
                            .infinity,
                        alignment:
                            .top
                    )
                    .scrollDismissesKeyboard(
                        .interactively
                    )
                    .scrollIndicators(
                        .hidden
                    )
                    .clipped()
                }
                .frame(
                    maxWidth:
                        .infinity,
                    maxHeight:
                        .infinity
                )
            }
        }
        .navigationTitle(
            "Craft Calculator"
        )
        .navigationBarTitleDisplayMode(
            .inline
        )
        .task {

            if case .idle =
                viewModel.viewState {

                await viewModel
                    .calculate()
            }
        }
    }


    // MARK: - Computed Properties

    private var easterEggType:
        CraftEasterEggType? {

        CraftEasterEggType
            .resolve(
                variant:
                    viewModel.variant,
                quantity:
                    viewModel.quantity
            )
    }


    private var localizedDisplayName:
        String {

        ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    viewModel
                        .variant
                        .uniqueName,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    viewModel
                        .variant
                        .displayName
            )
    }


    private var categoryTitleKey:
        LocalizedStringKey {

        let category =
            viewModel
                .variant
                .category
                .replacingOccurrences(
                    of: "_",
                    with: " "
                )
                .capitalized

        return LocalizedStringKey(
            category
        )
    }


    // MARK: - Views

    private var itemHeader:
        some View {

        HStack(
            spacing: 12
        ) {

            AlbionItemImageView(
                uniqueName:
                    viewModel
                        .variant
                        .uniqueName,
                size: 92
            )


            VStack(
                alignment:
                    .leading,
                spacing: 6
            ) {

                // Item Language
                Text(
                    verbatim:
                        localizedDisplayName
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


                // App Language
                Text(
                    "Tier \(viewModel.variant.tier) • Enchantment \(viewModel.variant.enchantment)"
                )
                .font(
                    .system(
                        size: 16,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )


                // App Language
                Text(
                    categoryTitleKey
                )
                .font(
                    .system(
                        size: 16,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }
        }
        .padding(
            .horizontal,
            12
        )
    }


    private var sectionDivider:
        some View {

        ParchmentDivider()
            .padding(
                .horizontal
            )
            .padding(
                .vertical,
                4
            )
    }


    private var background:
        some View {

        Image(
            "craft_detail"
        )
        .resizable()
        .ignoresSafeArea()
    }


    // MARK: - Private Methods

    private func easterEggButton(
        type:
            CraftEasterEggType
    ) -> some View {

        NavigationLink {

            CraftEasterEggView(
                type: type
            )

        } label: {

            Text(
                verbatim: "???"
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
            .frame(
                maxWidth:
                    .infinity
            )
            .frame(
                height: 64
            )
            .background {

                Image(
                    "daily_bonus_parchment_card"
                )
                .resizable()
            }
            .shadow(
                color:
                    Color.black.opacity(
                        0.30
                    ),
                radius: 4,
                x: 2,
                y: 2
            )
        }
        .buttonStyle(
            .plain
        )
    }
}


#if DEBUG

#Preview {

    NavigationStack {

        CraftItemDetailView(
            viewModel:
                .preview
        )
    }
}

#endif
