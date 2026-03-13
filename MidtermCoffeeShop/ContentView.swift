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
                                    
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}
