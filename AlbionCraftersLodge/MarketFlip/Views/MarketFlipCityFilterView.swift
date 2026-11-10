//
//  MarketFlipCityFilterView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 2.10.2026.
//

import SwiftUI

struct MarketFlipCityFilterView: View {

    // MARK: - Dependencies

    private let viewModel: MarketFlipViewModel


    // MARK: - Properties

    private let sourceCities = [
        "Lymhurst",
        "Bridgewatch",
        "Martlock",
        "Thetford",
        "Fort Sterling",
        "Brecilien",
        "Caerleon"
    ]


    // MARK: - Init

    init(
        viewModel: MarketFlipViewModel
    ) {
        self.viewModel = viewModel
    }


    // MARK: - Body

    var body: some View {
        HStack(spacing: 0) {
            ForEach(sourceCities, id: \.self) { city in
                cityButton(city: city)
            }
        }
        .padding(.horizontal, 20)
    }


    // MARK: - Private Methods

    private func cityButton(
        city: String
    ) -> some View {
        let isSelected =
            viewModel.selectedSourceCities.contains(city)

        let glowColor =
            CityImageResolver.glowColor(for: city)

        return Button {
            withAnimation(
                .easeInOut(duration: 0.18)
            ) {
                viewModel.toggleSourceCity(city)
            }
        } label: {
            Image(
                CityImageResolver.imageName(
                    for: city
                )
            )
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity)
            .padding(3)
            .aspectRatio(1, contentMode: .fit)
            .scaleEffect(
                isSelected ? 0.94 : 1
            )
            .offset(
                y: isSelected ? 1 : 0
            )
            .shadow(
                color: isSelected
                    ? glowColor.opacity(0.90)
                    : Color.clear,
                radius: 4
            )
            .shadow(
                color: isSelected
                    ? glowColor.opacity(0.75)
                    : Color.clear,
                radius: 8
            )
            .shadow(
                color: isSelected
                    ? glowColor.opacity(0.50)
                    : Color.clear,
                radius: 12
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(city)
    }
}

#if DEBUG

#Preview {
    MarketFlipCityFilterView(
        viewModel: .preview
    )
}

#endif
