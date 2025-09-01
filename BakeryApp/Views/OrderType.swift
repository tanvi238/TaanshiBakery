//
//  OrderType.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 07/07/25.
//

import Foundation

enum OrderType: String, CaseIterable, Identifiable {
    case delivery = "Home Delivery"
    case pickup = "Pickup from Store"

    var id: String { rawValue }
}
