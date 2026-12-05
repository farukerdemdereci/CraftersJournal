//
//  ViewState.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 12.09.2026.
//

import Foundation

enum ViewState: Equatable {
    case idle
    case loading
    case loaded
    case error(String)
}
