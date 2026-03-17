//
//  PaymentView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/17/26.
//

import SwiftUI
struct PaymentView: View {
    @Environment(CartModel.self) private var cart
    @State private var selectedPayMethod = "Credit Card"
    @State private var isProcessing = false
    @State private var navigateToConfirm = false
    
    let paymentMethods = ["Credit Card", "Apple Pay", "Cash", "Gift Card"]
    var subtotal: Double { cart.totalPrice }
    var tax: Double { cart.totalPrice * 0.08 }
    var total: Double { subtotal + tax }
    
    var body: some View {
        ZStack {
            Color(red: 0.12, green: 0.1, blue: 0.05).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    //total header
                    VStack(spacing: 6) {
                        Text("AMOUNT DUE")
                            .font(.system(size:11, weight: .bold))
                            .foregroundColor(Color(red: 0.65, green: 0.55, blue: 0.42))
                            .tracking(2.5)
                        Text("$\(String(format: "%.2f", total))")
                            .font(.system(size: 52, weight: .bold, design: .serif))
                            .foregroundColor(Color(red: 0.95, green: 0.8, blue: 0.35))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 28)
                    .background(Color(red: 0.2, green: 0.12, blue: 0.1))
                    
                    //order recap
                    VStack(alignment: .leading, spacing: 12) {
                        Text("ORDER SUMMARY")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color(red: 0.65, green: 0.55, blue: 0.42))
                            .tracking(2)
                        
                        ForEach(cart.items) { item in HStack {
                            Text(item.emoji + " " + item.name)
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0.85, green: 0.75, blue: 0.6))
                                .lineLimit(1)
                            Spacer()
                            Text("x\(item.quantity)  $\(String(format: "%.2f", item.price * Double(item.quantity)))")
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0.7, green: 0.6, blue: 0.45))
                        }
                        }
                        Divider().background(Color(red: 0.35, green: 0.25, blue: 0.15))
                        
                        HStack {
                            Text("Subtotal")
                                .foregroundColor(Color(red: 0.7, green: 0.6, blue: 0.5))
                            Spacer()
                            Text("$\(String(format: "%.2f", subtotal))")
                                .foregroundColor(Color(red: 0.88, green: 0.8, blue: 0.6))
                        }
                        .font(.system(size:14))
                        
                        HStack {
                            Text("Tax (8%)")
                                .foregroundColor(Color(red: 0.88, green: 0.78, blue: 0.6))
                        }
                        .font(.system(size:14))
                        
                        Divider().background(Color(red: 0.35, green: 0.25, blue: 0.15))
                        
                        HStack {
                            Text("Total")
                                .font(.system(size: 16, weight: .bold, design: .serif))
                                .foregroundColor(Color(red: 0.95, green: 0.85, blue: 0.65))
                            Spacer()
                            Text("$\(String(format: "%.2f", total))")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(red: 0.9, green: 0.7, blue: 0.3))
                        }
                    }
                    .padding(18)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.14, blue: 0.1)))
                    .padding(.horizontal, 20)
                    
                    //payment method
                    VStack(alignment: .leading, spacing: 12) {
                        Text("PAYMENT METHOD")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color(red: 0.65, green: 0.55, blue: 0.42))
                            .tracking(2)
                        
                        Picker("Payment Method", selection: $selectedPayMethod) {
                            ForEach(paymentMethods, id: \.self) { method in Text(method).tag(method)}
                        }
                        .pickerStyle(.segmented)
                        HStack(spacing:10) {
                            Image(systemName: "paymentIcon")
                                .foregroundColor(Color(red: 0.85, green: 0.55, blue: 0.25))
                            Text("Paying with \(selectedPayMethod)")
                                .font(.system(size:14))
                                .foregroundColor(Color(red: 0.75, green: 0.65, blue: 0.5))
                        }
                    }
                    .padding(18)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color(red: 0.2, green: 0.14, blue: 0.1)))
                    .padding(.horizontal, 20)
                    
                    //pay button
                    Button(action: processPayment) {
                        HStack(spacing: 10) {
                            if isProcessing {
                                ProgressView().tint(.white)
                            } else {
                                Image(systemName: "checkmark.shield.fill")
                            }
                            Text(isProcessing ? "Processing..." : "Pay Now  $\(String(format: "%.2f", total))")
                                .font(.system(size: 17, weight: .semibold))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(total > 0 ? Color(red: 0.85, green: 0.55, blue: 0.25): Color.gray.opacity(0.4))
                        .foregroundColor(total > 0 ? .white: Color.gray)
                        .cornerRadius(14)
                    }
                    .disabled(total == 0 || isProcessing)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }
                .padding(.top, 16)
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(isPresented: $navigateToConfirm) {
                OrderConfirmView()
            }
        }
    }
    var paymentIcon: String {
        switch selectedPayMethod {
        case "Apple Pay": return "apple.logo"
        case "Cash": return "banknote"
        case "Gift Card": return "gift"
        default: return "creditcard"
        }
    }
    func processPayment() {
        isProcessing = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isProcessing = false
            navigateToConfirm = true
        }
    }
}
