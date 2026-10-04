//
//  EasterEggView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 3.10.2026.
//

import Foundation
import SwiftUI

struct CraftEasterEggView: View {

    var body: some View {
        ZStack {
            Image("parchment_craft_item_detail_background")
                .resizable()
                .ignoresSafeArea()

            Text("You found it.")
                .font(
                    .system(
                        size: 26,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)
        }
        .navigationTitle("???")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        CraftEasterEggView()
    }
}
