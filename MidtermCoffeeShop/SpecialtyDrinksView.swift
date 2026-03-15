//
//  SpecialtyDrinksView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/15/26.
//

import SwiftUI

struct SpecialtyDrink: Identifiable {
    let id = UUID()
    let name: String
    let desc: String
    let price: Double
    let emoji: String
}

struct SpecialtyDrinksView: View {
    @Environment(CartModel.self) private var cart
    @State private var lastAdded: String? = nil
    @State private var showBanner = false
    
    let drinks: [SpecialtyDrink] = [
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER"),
        SpecialtyDrink(name: "FILLER", desc: "FILLER", price: 0, emoji: "FILLER")
    ]
    var body: some View {
        ZStack(alignment: .top) {
            Color(red: 0.12, green: 0.1, blue: 0.05).ignoresSafeArea()
            
            ScrollView {
                LazyVStack(spacing: 14) {
                    ForEach(drinks) { drink in DrinkCard(drink:drink) {
                        addDrink(drink)
                    }}
                }
                .padding(.horizontal,20)
                .padding(.vertical, 16)
            }
            
            //toast notif
        }
    }
}
