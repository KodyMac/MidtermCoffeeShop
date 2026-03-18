//
//  CartView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/15/26.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cart: CartModel
    @Environment(\.dismiss) var dismiss

    var tax: Double { cart.totalPrice * 0.08 }
    var total: Double { cart.totalPrice + tax }

    var body: some View {
        VStack {
            if cart.items.isEmpty {
                Spacer()
                Text("Your cart is empty")
                    .foregroundColor(.secondary)
                Button("Browse Menu") { dismiss() }
                    .padding(.top, 10)
                Spacer()
            } else {
                List {
                    Section("Items") {
                        ForEach(cart.items) { item in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(item.name)
                                    Text("Qty: \(item.quantity)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Text("$\(String(format: "%.2f", item.price * Double(item.quantity)))")
                            }
                        }
                        .onDelete { offsets in
                            cart.removeItem(at: offsets)
                        }
                    }

                    Section("Summary") {
                        HStack {
                            Text("Subtotal")
                            Spacer()
                            Text("$\(String(format: "%.2f", cart.totalPrice))")
                        }
                        HStack {
                            Text("Tax (8%)")
                            Spacer()
                            Text("$\(String(format: "%.2f", tax))")
                        }
                        HStack {
                            Text("Total")
                                .bold()
                            Spacer()
                            Text("$\(String(format: "%.2f", total))")
                                .bold()
                        }
                    }

                    Section {
                        NavigationLink(destination: PaymentView()) {
                            Text("Proceed to Checkout")
                                .foregroundColor(.brown)
                        }
                        Button("Add More Items") { dismiss() }
                            .foregroundColor(.brown)
                    }
                }
            }
        }
        .navigationTitle("Your Order")
    }
}
