//
//  OrderConfirmationView.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 06/07/25.
//

import SwiftUI

import SwiftUI


struct OrderConfirmationView: View {
    let orderType: OrderType
    let address: String
    
    @State private var showToast = true
    @State private var userRating = 0

    var body: some View {
        VStack(spacing: 24) {
            // Success Checkmark
            Image(systemName: "checkmark.seal.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.green)

            Text("Order Confirmed!")
                .font(.title)
                .fontWeight(.bold)

            if orderType == .delivery {
                VStack(spacing: 10) {
                    Text("Your order will be delivered to:")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                    Text(address)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .foregroundColor(.secondary)
                }
            } else {
                Text("Your order is ready for pickup at our store.")
                    .multilineTextAlignment(.center)
                    .font(.headline)
            }

            Spacer()

            // Back to Home Button (you can replace this with navigation logic)
            Button(action: {
                // Add navigation back logic here if needed
            }) {
                Text("Back to Home")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle("Thank You")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        OrderConfirmationView(orderType: .delivery, address: "123, MG Road, Pune")
    }
}
