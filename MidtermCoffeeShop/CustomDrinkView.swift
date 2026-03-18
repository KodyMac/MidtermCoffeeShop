//
//  CustomDrinkView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/14/26.
//

import SwiftUI

struct CustomDrinkView: View {
    @EnvironmentObject var cart: CartModel
    @Environment(\.dismiss) var dismiss

    @State private var selectedDrink = "Latte"
    @State private var selectedSize = "Medium"
    @State private var selectedMilk = "Whole Milk"
    @State private var extraShot = false
    @State private var decaf = false
    @State private var oatMilkUpgrade = false
    @State private var vanillaSyrup = false
    @State private var caramelDrizzle = false
    @State private var quantity = 1
    @State private var showAddedAlert = false

    let drinks = ["Latte", "Cappuccino", "Americano", "Cold Brew", "Mocha"]
    let sizes = ["Small", "Medium", "Large"]
    let milkOptions = ["Whole Milk", "Skim Milk", "Oat Milk", "Almond Milk", "Soy Milk"]

    let basePrices: [String: Double] = [
        "Latte": 4.50,
        "Cappuccino": 4.25,
        "Americano": 3.50,
        "Cold Brew": 5.00,
        "Mocha": 5.25
    ]

    var sizeMultiplier: Double {
        switch selectedSize {
        case "Small": return 0.85
        case "Large": return 1.20
        default: return 1.0
        }
    }

    var calculatedPrice: Double {
        var price = (basePrices[selectedDrink] ?? 4.50) * sizeMultiplier
        if extraShot { price += 0.75 }
        if oatMilkUpgrade { price += 0.60 }
        if vanillaSyrup { price += 0.50 }
        if caramelDrizzle { price += 0.50 }
        return price * Double(quantity)
    }

    var drinkDescription: String {
        var parts: [String] = [selectedSize, selectedDrink]
        if decaf { parts.insert("Decaf", at: 0) }
        if oatMilkUpgrade { parts.append("w/ Oat Milk") }
        if extraShot { parts.append("+ Extra Shot") }
        if vanillaSyrup { parts.append("+ Vanilla") }
        if caramelDrizzle { parts.append("+ Caramel") }
        return parts.joined(separator: " ")
    }

    var body: some View {
        Form {
            Section("Your Drink") {
                Picker("Drink", selection: $selectedDrink) {
                    ForEach(drinks, id: \.self) { Text($0) }
                }
                Picker("Size", selection: $selectedSize) {
                    ForEach(sizes, id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
                Picker("Milk", selection: $selectedMilk) {
                    ForEach(milkOptions, id: \.self) { Text($0) }
                }
            }

            Section("Extras") {
                Toggle("Extra Espresso Shot (+$0.75)", isOn: $extraShot)
                Toggle("Decaf", isOn: $decaf)
                Toggle("Oat Milk Upgrade (+$0.60)", isOn: $oatMilkUpgrade)
                Toggle("Vanilla Syrup (+$0.50)", isOn: $vanillaSyrup)
                Toggle("Caramel Drizzle (+$0.50)", isOn: $caramelDrizzle)
            }

            Section("Quantity") {
                Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
            }

            Section {
                Text("Total: $\(String(format: "%.2f", calculatedPrice))")
                    .font(.headline)

                Button("Add to Cart") {
                    addToCart()
                }
                .foregroundColor(.brown)
            }
        }
        .navigationTitle("Build Your Drink")
        .alert("Added to Cart!", isPresented: $showAddedAlert) {
            Button("Keep Ordering") { }
            Button("View Cart") { dismiss() }
        } message: {
            Text("\(quantity)x \(drinkDescription) — $\(String(format: "%.2f", calculatedPrice))")
        }
    }

    func addToCart() {
        let item = CartItem(
            name: drinkDescription,
            desc: "\(selectedSize) \(selectedDrink)",
            price: calculatedPrice / Double(quantity),
            quantity: quantity,
            emoji: "☕"
        )
        cart.addItem(item)
        showAddedAlert = true
    }
}
