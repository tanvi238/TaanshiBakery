//
//  CartSummaryView.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 06/07/25.
//

import SwiftUI

struct CartSummaryView: View {
    @EnvironmentObject var cartModel: CartViewModel

    var body: some View {
        if cartModel.cartItems.isEmpty {
            EmptyView()
        } else {
            VStack {
              
                HStack {
                    VStack(alignment: .leading) {
                        Text("\(cartModel.totalItems) item(s) added")
                            .font(.subheadline)
                            .bold()
                        Text("Total: ₹\(cartModel.totalPrice, specifier: "%.2f")")
                            .font(.caption)
                    }

                    Spacer()

                    NavigationLink(destination: CartView()) {
                        Text("View Cart")
                            .fontWeight(.semibold)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.brown)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.bottom, 10)
                .transition(.move(edge: .bottom))
                .animation(.easeInOut, value: cartModel.cartItems.count)
            }
        }
    }
}

#Preview {
    CartSummaryView()
}
