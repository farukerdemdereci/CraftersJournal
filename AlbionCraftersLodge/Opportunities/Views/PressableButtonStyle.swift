//
//  PressableButtonStyle.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct PressableButtonStyle: ButtonStyle {

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(
                configuration.isPressed
                ? 0.88
                : 1
            )
            .animation(
                .easeOut(duration: 0.1),
                value: configuration.isPressed
            )
    }
}
