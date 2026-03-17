//
//  CartView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/15/26.
//

import SwiftUI

struct CartView: View {
    @Environment(CartModel.self) private var cart
    @Environment(\.dismiss) var dismiss
    
    var subtotal: Double { cart.totalPrice }
    var tax: Double { cart.totalPrice * 0.08 } //too complicated?
    var total: Double { subtotal + tax }
    
    var body: some View {
        ZStack {
            Color(red: 0.12, green: 0.1, blue: 0.05).ignoresSafeArea()
            
            if cart.items.isEmpty {
                //empty state
                VStack(spacing: 20) {
                    Text("CART")
                        .font(.system(size:70))
                    Text("Your cart is empty")
                        .font(.system(size:22, weight: .bold, design: .serif))
                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.6))
                    Text("Add drinks to get started")
                        .foregroundColor(Color(red: 0.6, green: 0.52, blue: 0.4))
                    Button(action: { dismiss() }) {
                        Text("Browse Menu")
                            .font(.system(size:16, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 14)
                            .background(Color(red: 80, green: 50, blue: 20))
                            .cornerRadius(12)
                    }
                }
            } else {
                //cart content
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(spacing:14) {
                            //items header
                            HStack {
                                Text("ORDER ITEMS")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(Color(red: 0.65, green: 0.55, blue: 0.42))
                                    .tracking(2)
                                Spacer()
                                Text("\(cart.totalItems) item(s)")
                                    .font(.system(size:12))
                                    .foregroundColor(Color(red: 0.55, green: 0.45, blue: 0.35))
                            }
                            .padding(.horizontal,20)
                            .padding(.top, 16)
                            
                            //cart tiems
                            ForEach(cart.items) { item in CartItemRow(item: item) {
                                if let index = cart.items.firstIndex(where: { $0.id == item.id }) {
                                    cart.removeItem(at: IndexSet([index]))
                                }
                            }
                            }
                            
                            //order summary card
                            VStack(spacing: 12) {
                                Divider().background(Color(red: 0.35, green: 0.25, blue: 0.15))
                                HStack {
                                    Text("Subtotal")
                                        .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.5))
                                    Spacer()
                                    Text("$\(String(format: "%.2f", subtotal))")
                                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.6))
                                }
                                .font(.system(size:15))
                                
                                Divider().background(Color(red: 0.35, green: 0.25, blue: 0.15))
                                HStack {
                                    Text("Total")
                                        .font(.system(size: 18, weight: .bold, design: .serif))
                                        .foregroundColor(Color(red: 0.95, green: 0.85, blue: 0.65))
                                    Spacer()
                                    Text("$\(String(format: "%.2f", total))")
                                        .font(.system(size: 22, weight: .bold))
                                        .foregroundColor(Color(red: 0.9, green: 0.7, blue: 0.3))
                                }
                            }
                            .padding(16)
                            .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.15, blue: 0.1)))
                            .padding(.horizontal, 20)
                            .padding(.top, 8)
                        }
                    }
                    
                    //bottom buttons
                    VStack(spacing: 10) {
                        Divider().background(Color(red: 0.3, green: 0.2, blue: 0.15))
                        NavigationLink(destination: Text("Payment")) {
                            Text("Proceed to checkout")
                                .font(.system(size: 17, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 17)
                                .background(Color(red: 0.85, green: 0.55, blue: 0.25))
                                .foregroundColor(.white)
                                .cornerRadius(14)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: {dismiss()}) {
                            Text("Add More Items")
                                .font(.system(size: 15, weight: .medium))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color(red: 0.22, green: 0.16, blue: 0.1))
                                .foregroundColor(Color(red: 0.85, green: 0.65, blue: 0.4))
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color(red: 0.45, green: 0.3, blue: 0.2), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Color(red: 0.15, green: 0.1, blue: 0.07))
                }
            }
        }
        .navigationTitle("Your Order")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct CartItemRow: View {
    let item: CartItem
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.3, green: 0.2, blue: 0.1))
                    .frame(width: 48, height: 48)
                Text(item.emoji)
                    .font(.system(size: 22))
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(item.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.93, green: 0.83, blue: 0.63))
                    .lineLimit(1)
                Text("Qty: \(item.quantity)")
                    .font(.system(size: 12))
                    .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.4))
            }
            Spacer()
            Text("$\(String(format: "%.2f", item.price * Double(item.quantity)))")
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(Color(red: 0.9, green: 0.7, blue: 0.35))
            
            Button(action: onRemove) {
                Image(systemName: "trash")
                    .font(.system(size:14))
                    .foregroundColor(Color.red.opacity(0.7))
                    .padding(8)
                    .background(Color.red.opacity(0.12))
                    .cornerRadius(8)
            }
        }
        .padding(14)
        .padding(.horizontal, 20)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color(red: 0.2, green: 0.14, blue: 0.1)))
    }
}
