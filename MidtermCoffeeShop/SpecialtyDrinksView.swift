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
            if showBanner, let name = lastAdded {
                HStack(spacing: 10) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("\(name) added to cart")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                }
                .padding(.horizontal,20)
                .padding(.vertical, 12)
                .background(Capsule().fill(Color(red: 0.15, green: 0.15, blue: 0.15)))
                .shadow(radius: 10)
                .padding(.top, 16)
                .transition(.move(edge: .top).combined(with: .opacity))
                .animation(.spring(), value: showBanner)
            }
        }
        .navigationTitle("Specialty Drinks")
        .navigationBarTitleDisplayMode(.large)
    }
    
    func addDrink(_ drink: SpecialtyDrink) {
        let item = CartItem (
            name: drink.name,
            desc: drink.desc,
            price: drink.price,
            quantity: 1,
            emoji:drink.emoji
        )
        cart.addItem(item)
        lastAdded = drink.name
        withAnimation {
            showBanner = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation {
                showBanner = false
            }
        }
    }
}

struct DrinkCard: View {
    let drink: SpecialtyDrink
    let onAdd: () -> Void
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.3, green: 0.2, blue: 0.1))
                    .frame(width: 58, height: 58)
                Text(drink.emoji)
                    .font(.system(size:28))
            }
            
            VStack(alignment: .leading, spacing: 5) {
                Text(drink.name)
                    .font(.system(size: 15, weight: .semibold, design: .serif))
                    .foregroundColor(Color(red: 0.95, green: 0.85, blue: 0.7))
                    .lineLimit(1)
                Text(drink.desc)
                    .font(.system(size:12))
                    .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.4))
                    .lineLimit(2)
                Text("$\(String(format: "%.2f", drink.price))")
                    .font(.system(size:16, weight: .bold))
                    .foregroundColor(Color(red: 0.9, green: 0.7, blue: 0.35))
            }
            
            Spacer()
            
            Button(action: onAdd) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 30))
                    .foregroundColor(Color(red: 0.85, green: 0.55, blue: 0.25))
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 0.2, green: 0.14, blue: 0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(red: 0.35, green: 0.25, blue:0.15).opacity(0.5), lineWidth: 1)
                )
        )
    }
}
