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
                    VStack(alignement: .leading, spacing: 12) {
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
            }
        }
    }
}
