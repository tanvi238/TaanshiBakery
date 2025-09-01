//
//  BakeryAppApp.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 03/07/25.
//

import SwiftUI

@main
struct BakeryAppApp: App {
    var body: some Scene {
        WindowGroup {
            HomeScreen()
        }.environmentObject(CartViewModel())
    }
}
