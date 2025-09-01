//
//  CartView.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 04/07/25.
//

import SwiftUI

struct CartView: View {
    
    @EnvironmentObject  var cartModel : CartViewModel
    @State private var navigateToCheckoutView = false
    var body: some View {
        VStack{
            if cartModel.cartItems.isEmpty {
                Text("Your cart is empty.")
                    .font(.title3)
                    .padding()
            } else {
                List {
                    ForEach($cartModel.cartItems){ $cartItem in
                        HStack{
                            Image(cartItem.product.image)
                                .resizable()
                                .scaledToFill()
                                .frame(width:100,height:100)
                                .cornerRadius(8)
                            
                            
                            VStack(alignment: .leading,spacing: 5){
                                Text(cartItem.product.name)
                                    .font(.headline)
                                    .fontWeight(.semibold)
                                
                                Text("Size: \(cartItem.size)")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                Text("Price: ₹\(cartItem.price, specifier: "%.2f")")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                
                                Stepper("Qty: \(cartItem.quantity)", value: $cartItem.quantity, in: 1...10)
                                    .frame(width: 140)
                            }
                            
                        }
                    } .onDelete(perform: cartModel.remove)
                    
                    
                }.listStyle(.automatic)
                VStack{
                    HStack{
                        Text("Total:")
                            .font(.title2)
                            .fontWeight(.bold)
                        Spacer()
                        Text("₹\(cartModel.totalPrice, specifier: "%.2f")")
                            .font(.title2)
                            .fontWeight(.bold)
                    }.padding(.horizontal)
                    
                    Button(action: {
                        navigateToCheckoutView = true
                    }) {
                        Text("Checkout")
                            .font(.title3)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .cornerRadius(12)
                            .padding(.horizontal)
                    }
                }
            }
        }
        .navigationDestination(isPresented: $navigateToCheckoutView) {
            CheckoutView()
        }
        
    }
}

#Preview {
    CartView().environmentObject(CartViewModel())
}
