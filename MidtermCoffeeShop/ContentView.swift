//
//  ContentView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/13/26.
//
import SwiftUI

struct ContentView: View {
    @EnvironmentObject var cart: CartModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                NavigationLink(destination: CustomDrinkView()) {
                    Text("Build Your Drink")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.brown)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                NavigationLink(destination: SpecialtyDrinksView()) {
                    Text("Specialty Drinks")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.brown)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                NavigationLink(destination: CartView()) {
                    Text(cart.totalItems > 0 ? "View Order (\(cart.totalItems) items)" : "View Order")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.brown)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Midterm Coffee Shop")
        }
    }
}
