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
    let price: Double
}

struct SpecialtyDrinksView: View {
    @EnvironmentObject var cart: CartModel

    let drinks: [SpecialtyDrink] = [
        SpecialtyDrink(name: "FILLER", price: 6.50),
        SpecialtyDrink(name: "FILLER", price: 7.25),
        SpecialtyDrink(name: "FILLER", price: 6.75),
        SpecialtyDrink(name: "FILLER", price: 6.25),
        SpecialtyDrink(name: "FILLER", price: 5.75),
        SpecialtyDrink(name: "FILLER", price: 7.00),
        SpecialtyDrink(name: "FILLER", price: 6.50),
        SpecialtyDrink(name: "FILLER", price: 6.00)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(drinks) { drink in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(drink.name)
                                .font(.headline)
                            Text("$\(String(format: "%.2f", drink.price))")
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button("Add") {
                            cart.addItem(CartItem(
                                name: drink.name,
                                desc: drink.name,
                                price: drink.price,
                                quantity: 1,
                                emoji: "☕"
                            ))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.brown)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }
            }
            .padding()
        }
        .navigationTitle("Specialty Drinks")
    }
}
