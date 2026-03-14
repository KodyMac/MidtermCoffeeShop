//
//  ContentView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/13/26.
//
import SwiftUI

struct ContentView: View {
    @Environment(CartModel.self) private var cart
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.18, green: 0.12, blue: 0.08)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        //header
                        VStack(spacing: 8) {
                            Text("☕")
                                .font(.system(size: 60))
                                .padding(.top, 50)
                            
                            Text("Green Tea Oasis Cafe")
                                .font(.system(size: 38, weight: .bold, design: .serif))
                                .foregroundColor(Color(red: 0.75, green: 0.65, blue: 0.50))
                            
                            Text("Coffee & More")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(Color(red: 0.75, green: 0.65, blue: 0.50))
                                .tracking(2)
                                .textCase(.uppercase)
                        }
                        .padding(.bottom,30)
                        
                        //menu cards
                        VStack(spacing: 16) {
                            NavigationLink(destination: Text("Custom Drink")) {
                                MenuCard(
                                    emoji: "☕",
                                    title: "Build Your Drink",
                                    subtitle: "Craft your perfect treat",
                                    color: Color(red: 0.85, green: 0.55, blue: 0.25)
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: Text("Specialty Drinks")) {
                                MenuCard(
                                    emoji: "🌟",
                                    title: "Specialty Drinks",
                                    subtitle: "Uniquely curated drinks",
                                    color:Color(red: 0.55,green:0.35, blue: 0.75)
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: Text("Cart")) {
                                MenuCard(
                                    emoji: "🛒",
                                    title: "View Order",
                                    subtitle: cart.totalItems > 0 ? "\(cart.totalItems) item(s) $\(String(format: "%.2f", cart.totalPrice))" : "Your cart is empty",
                                    color: Color(red: 0.25, green: 0.65, blue: 0.45)
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct MenuCard: View {
    let emoji: String
    let title: String
    let subtitle: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(color.opacity(0.2))
                    .frame(width: 60, height: 60)
                Text(emoji)
                    .font(.system(size: 30))
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold, design: .serif))
                    .foregroundColor(Color(red: 0.95, green: 0.88, blue: 0.72))
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(Color(red: 0.70, green: 0.60, blue: 0.48))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(color.opacity(0.8))
                .font(.system(size: 14, weight: .semibold))
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color(red: 0.22, green: 0.16, blue: 0.10))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                ))
    }
}
