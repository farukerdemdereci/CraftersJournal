//
//  InlineLoadingStateView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 11.10.2026.
//

import Foundation
import SwiftUI

struct InlineLoadingView: View {

    var body: some View {
        ProgressView()
            .tint(AppColors.secondaryTextColor)
            .frame(
                maxWidth: .infinity,
                minHeight: 44
            )
    }
}
