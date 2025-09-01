//
//  RatingView.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 15/07/25.
//

import SwiftUI



struct RatingView: View {
    var itemName: String
    @Binding var rating: Int
    var onRated: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("How was \(itemName)?")
                .font(.headline)

            InlineStarRatingView(rating: $rating)

            Text("Tap a star to rate your experience.")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .shadow(radius: 4)
        .padding(.horizontal)
        .onChange(of: rating) { newValue in
            if newValue > 0 {
                onRated(newValue)
            }
        }
    }
}

struct InlineStarRatingView: View {
    @Binding var rating: Int
    var maxRating = 5

    var body: some View {
        HStack(spacing: 6) {
            ForEach(1...maxRating, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.yellow)
                    .onTapGesture {
                        rating = index
                    }
            }
        }
    }
}
#Preview {
    RatingView(itemName: "Red Velvet", rating: .constant(4)) { rating in
        print("User rated \(rating) stars")
    }
}
