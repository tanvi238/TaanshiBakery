//
//  Formatter.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 04/07/25.
//

import Foundation


let currencyFormatter: NumberFormatter = {
    let f = NumberFormatter()
    f.numberStyle = .currency
    f.currencyCode = "INR"
    return f
}()
