//
//  CartItem.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 04/07/25.
//

import Foundation

struct CartItem:Identifiable
{
    let id = UUID()
    let product:ProductModel
    let size: String
    var quantity:Int
    let price: Double 
}
