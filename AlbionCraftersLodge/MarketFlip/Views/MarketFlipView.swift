//
//  MarketFlipView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 5.09.2026.
//

import SwiftUI

struct MarketFlipView: View {

    let viewModel: MarketFlipViewModel
    let variants: [ItemVariant]

    private var itemIDs: [String] {
        variants.map(\.uniqueName)
    }

    private let sourceCities = [
        "Lymhurst",
        "Bridgewatch",
        "Martlock",
        "Thetford",
        "Fort Sterling",
        "Brecilien",
        "Caerleon"
    ]

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    background

                    VStack(spacing: 0) {
                        header
                        sourceCityFilter
                        contentSection
                    }
                    .padding(.top, geometry.safeAreaInsets.top + 10)

                    bannerRow
                }
                .ignoresSafeArea(edges: .top)
            }
            .toolbar(.hidden, for: .navigationBar)
            .task(id: itemIDs) {
                guard !variants.isEmpty else {
                    return
                }

                await viewModel.loadOpportunities(variants: variants)
            }
        }
    }

    // MARK: - Background

    private var background: some View {
        Image("parchment_flip_background")
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("Flipping")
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

    // MARK: - Banner

    private var bannerRow: some View {
        HStack(alignment: .top, spacing: 0) {
            ForEach(0..<6, id: \.self) { _ in
                Color.clear
                    .frame(maxWidth: .infinity)
                    .frame(height: 0)
            }

            bannerSection
                .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 20)
    }

    private var bannerSection: some View {
        GeometryReader { geometry in
            let bannerWidth = geometry.size.width * 1.8

            Image("red_banner")
                .resizable()
                .scaledToFit()
                .frame(width: bannerWidth)
                .overlay {
                    GeometryReader { bannerGeometry in
                        sortButton(
                            size: geometry.size.width * 0.55
                        )
                        .position(
                            x: bannerGeometry.size.width / 2,
                            y: bannerGeometry.size.height * 0.65
                        )
                    }
                }
                .position(
                    x: geometry.size.width / 2,
                    y: 70
                )
                .alignmentGuide(.top) { _ in 0 }
        }
    }

    // MARK: - Source City Filter

    private var sourceCityFilter: some View {
        HStack(spacing: 0) {
            ForEach(sourceCities, id: \.self) { city in
                cityButton(city: city)
            }
        }
        .padding(.horizontal, 20)
    }

    private func cityButton(city: String) -> some View {
        let isSelected = viewModel.selectedSourceCities.contains(city)

        return Button {
            viewModel.toggleSourceCity(city)
        } label: {
            Image(CityImageResolver.imageName(for: city))
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .padding(3)
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    Rectangle()
                        .stroke(
                            isSelected
                            ? AppColors.goldColor
                            : Color.clear,
                            lineWidth: 1
                        )
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(city)
    }

    // MARK: - Content

    @ViewBuilder
    private var contentSection: some View {
        switch viewModel.state {

        case .idle:
            Spacer()

        case .loading:
            LoadingStateView(
                text: "Scanning the markets..."
            )

        case .loaded:
            if viewModel.filteredOpportunities.isEmpty {
                emptyState
            } else {
                opportunityList
            }

        case .error(let message):
            errorState(message)
        }
    }

    // MARK: - Opportunity List

    private var opportunityList: some View {
        ScrollView {
            LazyVStack(spacing: 10) {
                ForEach(
                    viewModel.filteredOpportunities
                ) { opportunity in
                    MarketFlipCardView(
                        opportunity: opportunity
                    )
                }
            }
            .padding(.horizontal, 10)
            .padding(.top, 2)
            .padding(.bottom, 40)
        }
        .scrollIndicators(.hidden)
    }

    // MARK: - Sort

    private func sortButton(size: CGFloat) -> some View {
        Button {
            viewModel.toggleSort()
        } label: {
            Image(
                viewModel.sort == .profit
                ? "silver_icon"
                : "hourglass"
            )
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .shadow(
                color: .black.opacity(0.2),
                radius: 2,
                y: 1
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 10) {
            Spacer()

            Image(systemName: "arrow.left.arrow.right")
                .font(
                    .system(size: 32)
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            Text("Fırsat Bulunamadı")
                .font(
                    .system(
                        size: 20,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Text("Seçilen şehirlerde uygun flip fırsatı bulunamadı.")
            .font(.caption)
            .multilineTextAlignment(.center)
            .foregroundStyle(AppColors.secondaryTextColor)

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Error State

    private func errorState(_ message: String) -> some View {
        VStack(spacing: 12) {
            Spacer()

            Image(systemName: "exclamationmark.triangle")
            .font(
                .system(size: 32)
            )
            .foregroundStyle(AppColors.secondaryTextColor)

            Text("Bir Hata Oluştu")
                .font(
                    .system(
                        size: 20,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Text(message)
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundStyle(AppColors.secondaryTextColor)

            Button {
                Task {
                    await viewModel.loadOpportunities(variants: variants)
                }
            } label: {
                Text("Tekrar Dene")
                    .font(
                        .system(
                            size: 16,
                            weight: .semibold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(AppColors.parchmentColor)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 11)
                    .background {
                        RoundedRectangle(cornerRadius: 8)
                        .fill(AppColors.selectedBrown)
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                            .stroke(AppColors.goldColor
                                    .opacity(0.65),
                                    lineWidth: 1
                            )
                        }
                    }
                    .shadow(
                        color: .black.opacity(0.15),
                        radius: 2,
                        y: 1
                    )
            }
            .buttonStyle(.plain)

            Spacer()
            Spacer()
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }
}

#Preview {
    MarketFlipView(
        viewModel: MarketFlipViewModel(),
        variants: []
    )
}
