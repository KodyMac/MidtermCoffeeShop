//
//  CustomDrinkView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/14/26.
//

import SwiftUI

struct CustomDrinkView: View {
    @Environment(CartModel.self) private var cart
    @Environment(\.dismiss) var dismiss
    
    //pickers
    @State private var selectedDrink = "Latte"
    @State private var selectedSize = "Medium"
    @State private var selectedMilk = "Whole Milk"
    
    //toggles
    @State private var extraShot = false
    @State private var decaf = false
    @State private var oatMilkUpgrade = false
    @State private var vanillaSyrup = false
    @State private var caramelDrizzle = false
    
    //stepper
    @State private var quantity = 1
    
    //alert
    @State private var showAddedAlert = false
    
    let drinks = ["Latte", "Cappuccino", "Americano", "Cold Brew", "Mocha"]
    let sizes = ["Small", "Medium", "Large"]
    let milkOptions = ["Whole Milk", "Skim Milk", "Oat Milk", "Almond Milk", "Coconut Milk"]
    
    let basePrices: [String: Double] = [
        "Latte": 4.50,
        "Cappuccino": 4.25,
        "Americano": 3.50,
        "Cold Brew":5.00,
        "Mocha": 5.50
    ]
    
    var sizeMult: Double {
        switch selectedSize {
        case "Small": return 0.85
        case "Large": return 1.20
        default: return 1.0
        }
    }
    
    var calculatedPrice: Double {
        var price = (basePrices[selectedDrink] ?? 4.50) * sizeMult
        if extraShot { price += 0.75 }
        if oatMilkUpgrade { price += 0.60 }
        if vanillaSyrup { price += 0.50}
        if caramelDrizzle { price += 0.5}
        return price * Double(quantity)
    }
    
    var drinkDescription: String {
        var parts: [String] = [selectedSize, selectedDrink]
        if decaf { parts.insert("Decaf", at: 0) }
        if oatMilkUpgrade { parts.append("w/ Oat Milk")}
        if extraShot { parts.append("+ Extra Shot")}
        if vanillaSyrup { parts.append("+ Vanilla")}
        if caramelDrizzle { parts.append("+ Caramel")}
        return parts.joined(separator: " ")
    }
    
    var body: some View {
        ZStack {
            Color(red:0.12, green: 0.1, blue: 0.05).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing:20) {
                    //price banner
                    VStack(spacing:4) {
                        Text("$\(String(format: "%.2f", calculatedPrice))")
                            .font(.system(size: 42, weight: .bold, design: .serif))
                            .foregroundColor(Color(red: 0.95, green: 0.8, blue: 0.4))
                        Text(drinkDescription)
                            .font(.system(size: 13))
                            .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.4))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 20)
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.2, green: 0.1, blue: 0.8))
                    
                    //drink picker
                    VStack(alignment: .leading, spacing: 12) {
                        Text("CHOOSE YOUR DRINK")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.75, green: 0.6, blue: 0.5))
                            .tracking(1.5)
                        
                        Picker("Drink", selection: $selectedDrink) {
                            ForEach(drinks, id: \.self) { drink in Text(drink).tag(drink)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 120)
                        .clipped()
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                    .padding(.horizontal, 20)
                    
                    //size picker
                    VStack(alignment: .leading, spacing: 12) {
                        Text("SIZE")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.75, green: 0.6, blue: 0.4))
                            .tracking(1.5)
                        
                        Picker("Size", selection: $selectedSize) {
                            ForEach(sizes, id: \.self) { size in Text(size).tag(size)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                    .padding(.horizontal,20)
                    
                    //milk picker
                    VStack(alignment: .leading, spacing: 12) {
                        Text("MILK")
                            .font(.system(size:12, weight: .bold))
                            .foregroundColor(Color(red: 0.75, green: 0.6, blue: 0.5))
                            .tracking(1.5)
                        
                        Picker("Milk", selection: $selectedMilk) {
                            ForEach(milkOptions, id: \.self) { milk in Text(milk).tag(milk)}
                        }
                        .pickerStyle(.menu)
                        .tint(Color(red: 0.85, green:0.55, blue: 0.25))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                    .padding(.horizontal,20)
                    
                    //toggles
                    VStack(alignment: .leading, spacing:0) {
                        Text("CUSTOMIZATIONS")
                            .font(.system(size:12,weight: .bold))
                            .foregroundColor(Color(red: 0.75, green: 0.6, blue: 0.5))
                            .tracking(1.5)
                            .padding(.bottom, 12)
                        
                        ForEach([
                            ("Extra Espresso Shot", "+$0.75", $extraShot),
                            ("Decaf", "No extra charge", $decaf),
                            ("Oat Milk", "+$0.60", $oatMilkUpgrade),
                            ("Vanilla Syrup", "+$0.50", $vanillaSyrup),
                            ("Caramel Drizzle", "+$0.50", $caramelDrizzle)
                        ], id: \.0) {label, detail, binding in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(label)
                                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.65))
                                    Text(detail)
                                        .font(.system(size:12))
                                        .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.4))
                                }
                                Spacer()
                                Toggle("", isOn: binding)
                                    .tint(Color(red: 0.85, green: 0.55, blue: 0.25))
                            }
                            .padding(.vertical,8)
                            Divider().background(Color(red: 0.3, green: 0.2, blue: 0.15))
                        }
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                    .padding(.horizontal, 20)
                    
                    //stepper
                    VStack(alignment: .leading, spacing: 12) {
                        Text("QUANTITY")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.75, green: 0.6, blue: 0.5))
                            .tracking(1.5)
                        
                        HStack {
                            Text("How many?")
                                .foregroundColor(Color(red: 0.8, green: 0.7, blue: 0.5))
                            Spacer()
                            Stepper("\(quantity)", value: $quantity, in: 1...10)
                                .foregroundColor(Color(red:0.95,green: 0.85, blue: 0.65))
                        }
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                    .padding(.horizontal, 20)
                    
                    //add to cart button
                    Button(action: addToCart) {
                        HStack {
                            Image(systemName: "cart.badge.plus")
                            Text("Add to Cart: $\(String(format: "%.2f", calculatedPrice))")
                                .font(.system(size:17, weight: .semibold))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color(red: 0.85, green: 0.55, blue: 0.25))
                        .foregroundColor(.white)
                        .cornerRadius(16)
                    }
                    .padding(.horizontal,20)
                    .padding(.bottom, 30)
            }
                .padding(.top, 16)
        }
    }
        .navigationTitle("Build Your Drink")
        .navigationBarTitleDisplayMode(.large)
        .alert("Added to Cart!", isPresented: $showAddedAlert) {
            Button("Keep Ordering") { }
            Button("View Cart") { dismiss() }
        } message: {
            Text("\(quantity)x \(drinkDescription) added for $\(String(format: "%.2f", calculatedPrice))")
        }
        }
    func addToCart() {
        let item = CartItem(
            name: drinkDescription,
            desc: "\(selectedSize) \(selectedDrink) customized",
            price: calculatedPrice / Double(quantity),
            quantity: quantity,
            emoji: "☕"
            )
        cart.addItem(item)
        showAddedAlert = true
    }
}
