//
//  ProductModel.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 03/07/25.
//

import Foundation

struct ProductModel:Identifiable
{
    let id = UUID()
    let name:String
    let price:Double
    let image:String
    let category:String
    let description:String
    let sizes: [String]
    let prices: [String: Double]
    
}


