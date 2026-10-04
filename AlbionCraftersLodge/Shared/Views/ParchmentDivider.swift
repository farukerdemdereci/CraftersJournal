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

            Diamond()
                .fill(AppColors.secondaryTextColor.opacity(0.75))
                .frame(width: 6, height: 6)

            Rectangle()
                .fill(AppColors.secondaryTextColor.opacity(0.35))
                .frame(height: 1)
        }
    }
}

private struct Diamond: Shape {

    func path(in rect: CGRect) -> Path {
        var path = Path()

        path.move(
            to: CGPoint(
                x: rect.midX,
                y: rect.minY
            )
        )

        path.addLine(
            to: CGPoint(
                x: rect.maxX,
                y: rect.midY
            )
        )

        path.addLine(
            to: CGPoint(
                x: rect.midX,
                y: rect.maxY
            )
        )

        path.addLine(
            to: CGPoint(
                x: rect.minX,
                y: rect.midY
            )
        )

        path.closeSubpath()

        return path
    }
}
