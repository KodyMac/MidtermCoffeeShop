//
//  OrderConfirmView.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/17/26.
//

import SwiftUI

struct OrderConfirmView: View {
    @Environment(CartModel.self) private var cart
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.12, green: 0.09, blue: 0.06).ignoresSafeArea()
            VStack(spacing:24) {
                Spacer()
                Text("Order Successful!")
                    .font(.system(size: 32, weight: .bold, design: .serif))
                    .foregroundColor(Color(red: 0.95, green: 0.9, blue: 0.72))
                Text("Your order has been placed.")
                    .font(.system(size:16))
                    .foregroundColor(Color(red: 0.7, green: 0.8, blue: 0.65))
                Spacer()
                
                Button(action: startNewOrder) {
                    Text("Start a new order")
                        .font(.system(size:17, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color(red: 0.85, green: 0.55, blue: 0.25))
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
            }
            .multilineTextAlignment(.center)
            .padding(.horizontal, 20)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    func startNewOrder() {
        cart.clearCart()
        dismiss()
    }
}
