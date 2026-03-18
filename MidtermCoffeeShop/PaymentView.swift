//
//  PaymentView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/17/26.
//

import SwiftUI

struct PaymentView: View {
    @EnvironmentObject var cart: CartModel
    @State private var selectedPaymentMethod = "Credit Card"
    @State private var isProcessing = false
    @State private var navigateToConfirmation = false

    let paymentMethods = ["Credit Card", "Apple Pay", "Cash", "Gift Card"]

    var tax: Double { cart.totalPrice * 0.08 }
    var total: Double { cart.totalPrice + tax }

    var body: some View {
        Form {
            Section("Amount Due") {
                Text("$\(String(format: "%.2f", total))")
                    .font(.largeTitle)
                    .bold()
            }

            Section("Order Summary") {
                ForEach(cart.items) { item in
                    HStack {
                        Text(item.name)
                        Spacer()
                        Text("×\(item.quantity)  $\(String(format: "%.2f", item.price * Double(item.quantity)))")
                            .foregroundColor(.secondary)
                    }
                }
                HStack {
                    Text("Tax (8%)")
                    Spacer()
                    Text("$\(String(format: "%.2f", tax))")
                }
                HStack {
                    Text("Total").bold()
                    Spacer()
                    Text("$\(String(format: "%.2f", total))").bold()
                }
            }

            Section("Payment Method") {
                Picker("Method", selection: $selectedPaymentMethod) {
                    ForEach(paymentMethods, id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
            }

            Section {
                Button(action: processPayment) {
                    HStack {
                        Spacer()
                        if isProcessing {
                            ProgressView()
                        } else {
                            Text("Pay Now")
                        }
                        Spacer()
                    }
                }
                .disabled(total == 0 || isProcessing)
                .foregroundColor(total == 0 ? .gray : .brown)
            }
        }
        .navigationTitle("Checkout")
        .navigationDestination(isPresented: $navigateToConfirmation) {
            OrderConfirmView()
        }
    }

    func processPayment() {
        isProcessing = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isProcessing = false
            navigateToConfirmation = true
        }
    }
}
