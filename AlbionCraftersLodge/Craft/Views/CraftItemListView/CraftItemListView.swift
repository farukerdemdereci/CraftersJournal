//
//  CraftCalculatorEntryView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 8.09.2026.

//

import SwiftUI

struct CraftItemListView: View {

    let viewModel: CraftItemListViewModel

    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack {
                    background

                    VStack(spacing: 0) {
                        header
                        searchBar
                        contentSection
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .padding(.top, geometry.safeAreaInsets.top + 10)
                }
                .ignoresSafeArea(edges: .top)
            }
            .toolbar(.hidden, for: .navigationBar)
            .task {
                if case .idle = viewModel.state {
                    viewModel.loadItems()
                }
            }
        }
    }

    // MARK: - Background

    private var background: some View {
        Image("parchment_craft_list_background")
            .resizable()
            .ignoresSafeArea()
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("Craft")
                .font(
                    .system(
                        size: 38,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Spacer()
        }
        .padding()
    }

    // MARK: - Search

    private var searchBar: some View {
        VStack(spacing: 6) {
            HStack(spacing: 10) {

                Image(systemName: "magnifyingglass")
                    .font(
                        .system(size: 20, weight: .medium)
                    )
                    .foregroundStyle(
                        AppColors.textColor.opacity(0.80)
                    )

                TextField("Find a recipe...", text: $searchText)
                .font(
                    .system(
                        size: 20,
                        weight: .regular,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                if !searchText.isEmpty {
                    Button {
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark")
                            .font(
                                .system(size: 14, weight: .semibold)
                            )
                            .foregroundStyle(AppColors.textColor.opacity(0.60)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .frame(height: 32)

            ParchmentDivider()
        }
        .padding(.horizontal, 24)
    }

    // MARK: - Content

    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.state {

        case .idle:
            Spacer()

        case .loading:
            loadingState

        case .loaded:
            if filteredVariants.isEmpty {
                emptyState
            } else {
                itemList
            }

        case .error(let message):
            ErrorStateView(
                title: "Something Went Wrong",
                message: message
            )
        }
    }

    // MARK: - Item List

    private var itemList: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(filteredVariants, id: \.uniqueName) { variant in
                    
                    NavigationLink {
                        CraftItemDetailView(variant: variant)
                        
                    } label: {
                        CraftItemRowView(variant: variant)
                    }
                    .buttonStyle(.plain)
                    
                    ParchmentDivider()
                        .padding(.horizontal, 24)
                }
            }
        }
        .padding(.bottom, 42)
        .padding(.top, 28)
        .scrollDismissesKeyboard(.interactively)
        .scrollIndicators(.hidden)
        .background {
            cardBackground
        }
        .padding(.horizontal, 10)
    }

    // MARK: - Loading

    private var loadingState: some View {
        VStack(spacing: 10) {
            Spacer()

            ProgressView()
                .tint(AppColors.textColor)

            Text("Loading items...")
                .font(
                    .system(size: 16, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            Spacer()
            Spacer()
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 10) {
            Spacer()

            Image(systemName: "magnifyingglass")
                .font(
                    .system(size: 30)
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            Text("No Recipes Found")
                .font(
                    .system(
                        size: 20,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Text("Try searching for another item.")
            .font(
                .system(size: 13, design: .serif)
            )
            .foregroundStyle(AppColors.secondaryTextColor)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Filtering

    private var filteredVariants: [ItemVariant] {
        guard !searchText.isEmpty else {
            return viewModel.variants
        }

        return viewModel.variants.filter { variant in
            variant.displayName
                .localizedCaseInsensitiveContains(
                    searchText
                )
            ||
            variant.uniqueName
                .localizedCaseInsensitiveContains(
                    searchText
                )
        }
    }
    
    private var cardBackground: some View {
        Image("parchment_card_5")
            .resizable()
    }
}

#Preview {
    CraftItemListView(
        viewModel: CraftItemListViewModel()
    )
}
