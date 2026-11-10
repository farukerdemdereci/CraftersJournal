//
//  SupabaseConfig.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.10.2026.
//

import Foundation
import Supabase

enum SupabaseConfig {

    static let client = SupabaseClient(
        supabaseURL: URL(
            string: "https://wvhulscwnbyvuuofoapa.supabase.co"
        )!,
        supabaseKey: "sb_publishable_wZaHUbNu7FO25WFgoqeX8w_c7XwgXcC"
    )
}
