//
//  CoffeeShopApp.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/13/26.
//

import SwiftUI

@main
struct CoffeeShopApp: App {
    @StateObject private var cart = CartModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(cart)
        }
    }
}
