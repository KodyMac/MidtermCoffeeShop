//
//  CartModel.swift
//  MidtermCoffeeShop
//
//  Created by Kody McNamara on 3/13/26.
//

import SwiftUI
import Combine

struct CartItem: Identifiable {
    let id = UUID()
    var name: String
    var desc: String
    var price: Double
    var quantity: Int
    var emoji: String
    
}

class CartModel: ObservableObject {
    @Published var items: [CartItem] = []
    
    var totalPrice: Double {
        items.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }
    
    var totalItems: Int {
        items.reduce(0) { $0 + $1.quantity }
    }
    
    func addItem(_ item: CartItem) {
        if let index = items.firstIndex(where: { $0.name == item.name }) {
            items[index].quantity += item.quantity
        } else {
            items.append(item)
        }
    }
    func removeItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
    
    func clearCart() {
        items.removeAll()
    }
}
