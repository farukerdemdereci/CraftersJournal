//
//  CraftCalculatorEntryView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.

//

import SwiftUI

struct CraftItemListView: View {

    // MARK: - Properties

    let viewModel: CraftItemListViewModel
    let selectedServer: AlbionServer


    // MARK: - State

    @State
    private var searchText = ""

    @FocusState
    private var isSearchFocused: Bool


    // MARK: - Init

    init(
        viewModel: CraftItemListViewModel,
        selectedServer: AlbionServer
    ) {

        self.viewModel =
            viewModel

        self.selectedServer =
            selectedServer
    }


    // MARK: - Body

    var body: some View {

        NavigationStack {

            GeometryReader { geometry in

                ZStack {

                    background


                    VStack(
                        spacing: 0
                    ) {

                        header

                        searchBar


                        contentSection
                            .frame(
                                maxWidth:
                                    .infinity,

                                maxHeight:
                                    .infinity
                            )
                            .padding(
                                .top,
                                6
                            )
                    }
                    .padding(
                        .top,
                        geometry.safeAreaInsets.top + 10
                    )
                }
                .ignoresSafeArea(
                    edges:
                        .top
                )
            }
            .toolbar(
                .hidden,
                for:
                    .navigationBar
            )
            .task {

                if case .idle =
                    viewModel.viewState {

                    viewModel.loadItems()
                }
            }
        }
    }


    // MARK: - Background

    private var background:
        some View {

        Image(
            "craft"
        )
        .resizable()
        .ignoresSafeArea()
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isSearchFocused =
                false
        }
    }


    // MARK: - Header

    private var header:
        some View {

        HStack {

            Text(
                "Craft"
            )
            .font(
                .system(
                    size:
                        38,

                    weight:
                        .bold,

                    design:
                        .serif
                )
            )
            .foregroundStyle(
                AppColors.textColor
            )


            Spacer()
        }
        .padding()
        .contentShape(
            Rectangle()
        )
        .onTapGesture {

            isSearchFocused =
                false
        }
    }


    // MARK: - Search

    private var searchBar:
        some View {

        VStack(
            spacing: 8
        ) {

            HStack(
                spacing: 10
            ) {

                Image(
                    systemName:
                        "magnifyingglass"
                )
                .font(
                    .system(
                        size:
                            20,

                        weight:
                            .medium
                    )
                )
                .foregroundStyle(
                    AppColors
                        .textColor
                        .opacity(
                            0.80
                        )
                )


                TextField(
                    "",
                    text:
                        $searchText,

                    prompt:
                        Text(
                            "Find a recipe..."
                        )
                        .foregroundStyle(
                            AppColors
                                .textColor
                                .opacity(
                                    0.75
                                )
                        )
                )
                .font(
                    .system(
                        size:
                            20,

                        weight:
                            .regular,

                        design:
                            .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )
                .textInputAutocapitalization(
                    .never
                )
                .autocorrectionDisabled()
                .focused(
                    $isSearchFocused
                )


                if !searchText.isEmpty {

                    Button {

                        searchText =
                            ""

                    } label: {

                        Image(
                            systemName:
                                "xmark"
                        )
                        .font(
                            .system(
                                size:
                                    14,

                                weight:
                                    .semibold
                            )
                        )
                        .foregroundStyle(
                            AppColors
                                .textColor
                                .opacity(
                                    0.60
                                )
                        )
                    }
                    .buttonStyle(
                        .plain
                    )
                }
            }
            .frame(
                height:
                    32
            )


            ParchmentDivider()
        }
        .padding(
            .horizontal,
            24
        )
    }


    // MARK: - Content

    @ViewBuilder
    private var contentSection:
        some View {

        switch viewModel.viewState {

        case .idle:

            Spacer()


        case .loading:

            LoadingStateView(
                text:
                    "Loading items..."
            )


        case .loaded:

            if filteredVariants.isEmpty {

                EmptyStateView(
                    systemImage:
                        "magnifyingglass",

                    title:
                        "No Recipes Found",

                    message:
                        "Try searching for another item."
                )

            } else {

                itemList
            }


        case .error(
            let message
        ):

            ErrorStateView(
                title:
                    "Something Went Wrong",

                message:
                    message,

                onRetry: {

                    viewModel.loadItems()
                }
            )
        }
    }


    // MARK: - Item List

    private var itemList:
        some View {

        ScrollView {

            LazyVStack(
                spacing: 0
            ) {

                ForEach(
                    filteredVariants,
                    id:
                        \.uniqueName
                ) { variant in

                    NavigationLink {

                        CraftItemDetailView(
                            viewModel:
                                CraftItemDetailViewModel(
                                    server:
                                        selectedServer,

                                    variant:
                                        variant
                                )
                        )

                    } label: {

                        CraftItemRowView(
                            variant:
                                variant
                        )
                    }
                    .buttonStyle(
                        .plain
                    )


                    ParchmentDivider()
                        .padding(
                            .horizontal,
                            24
                        )
                }
            }
        }
        .padding(
            .bottom,
            34
        )
        .padding(
            .top,
            32
        )
        .scrollDismissesKeyboard(
            .interactively
        )
        .scrollIndicators(
            .hidden
        )
        .background {

            cardBackground
        }
        .contentShape(
            Rectangle()
        )
        .simultaneousGesture(

            TapGesture()
                .onEnded {

                    isSearchFocused =
                        false
                }
        )
        .padding(
            .horizontal,
            10
        )
    }


    // MARK: - Filtering

    private var filteredVariants:
        [ItemVariant] {

        guard
            !searchText.isEmpty
        else {

            return viewModel
                .variants
        }


        return viewModel
            .variants
            .filter { variant in

                variant
                    .displayName
                    .localizedCaseInsensitiveContains(
                        searchText
                    )

                ||

                variant
                    .uniqueName
                    .localizedCaseInsensitiveContains(
                        searchText
                    )
            }
    }


    // MARK: - Card Background

    private var cardBackground:
        some View {

        Image(
            "parchment_card_5"
        )
        .resizable()
    }
}


#if DEBUG

#Preview {

    CraftItemListView(
        viewModel:
            CraftItemListViewModel(),

        selectedServer:
            .europe
    )
}

#endif
