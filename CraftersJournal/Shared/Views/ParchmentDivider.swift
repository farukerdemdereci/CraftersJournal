//
//  ParchmentDivider.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation
import SwiftUI

struct ParchmentDivider: View {

    var body: some View {
        HStack(spacing: 6) {
            Rectangle()
                .fill(AppColors.secondaryTextColor.opacity(0.35))
                .frame(height: 1)

            Rectangle()
                .fill(AppColors.secondaryTextColor.opacity(0.75))
                .frame(width: 5, height: 5)
                .rotationEffect(.degrees(45))

            Rectangle()
                .fill(AppColors.secondaryTextColor.opacity(0.35))
                .frame(height: 1)
        }
    }
}
