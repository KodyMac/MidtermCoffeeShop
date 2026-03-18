//
//  OrderConfirmView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/17/26.
//

import SwiftUI

struct OrderConfirmView: View {
    @EnvironmentObject var cart: CartModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text("✅")
                .font(.system(size: 80))

            Text("Order Successful!")
                .font(.largeTitle)
                .bold()

            Text("Your order has been placed.")
                .foregroundColor(.secondary)

            Spacer()

            Button("Start a New Order") {
                cart.clearCart()
                dismiss()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.brown)
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
        .navigationBarBackButtonHidden(true)
    }
}
