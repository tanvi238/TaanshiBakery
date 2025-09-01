//
//  CartViewModel.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 04/07/25.
//

import Foundation

class CartViewModel:ObservableObject{
    @Published var cartItems:[CartItem] = []
    var totalPrice: Double {
        cartItems.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }

    
    var totalItems: Int {
            cartItems.reduce(0) { $0 + $1.quantity }
        }



    func add(product: ProductModel, quantity: Int, size: String) {
        if let index = cartItems.firstIndex(where: { $0.product.id == product.id && $0.size == size }) {
            cartItems[index].quantity += quantity
        } else {
            let selectedPrice = product.prices[size] ?? 0.0  
            let newItem = CartItem(product: product, size: size, quantity: quantity, price: selectedPrice)
            cartItems.append(newItem)
        }
    }
    

    
    func updateQuantity(product:ProductModel,newQuantity:Int){
        if let index = cartItems.firstIndex(where: {$0.id == product.id}){
            cartItems[index].quantity = newQuantity
        }
    }

    func remove(offset:IndexSet){
        cartItems.remove(atOffsets: offset)
    }
    
   
}

