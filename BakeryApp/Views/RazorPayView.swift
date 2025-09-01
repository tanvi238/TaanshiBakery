//
//  RazorPayView.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 06/07/25.
//

import Foundation
import SwiftUI
import Razorpay

class PaymentDelegate: NSObject, RazorpayPaymentCompletionProtocolWithData {
    var onSuccess: (() -> Void)?
    var onFailure: ((String) -> Void)?

    init(onSuccess: (() -> Void)? = nil, onFailure: ((String) -> Void)? = nil) {
        self.onSuccess = onSuccess
        self.onFailure = onFailure
    }

    func onPaymentSuccess(_ payment_id: String, andData response: [AnyHashable : Any]?) {
        print("✅ Payment Success: \(payment_id)")
        onSuccess?()
    }

    func onPaymentError(_ code: Int32, description str: String, andData response: [AnyHashable : Any]?) {
        print("❌ Payment Failed: \(str)")
        onFailure?(str)
    }
}

struct RazorpayView: UIViewControllerRepresentable {
    var amount: Double
    var onSuccess: () -> Void
    var onFailure: (String) -> Void

    func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        DispatchQueue.main.async {
            let delegate = PaymentDelegate(onSuccess: onSuccess, onFailure: onFailure)
            let razorpay = RazorpayCheckout.initWithKey("rzp_test_nTN5Ge2t5ocIko", andDelegateWithData: delegate)


            let options: [String: Any] = [
                "amount": Int(amount * 100), // paise
                "currency": "INR",
                "name": "Taanshi Temptations",
                "description": "Bakery Order",
                "prefill": [
                    "email": "test@example.com",
                    "contact": "7838736491"
                ],
                "method": "upi",  // ✅ restrict to UPI
                "theme": [
                    "color": "#3399cc"
                ]
            ]

            razorpay.open(options, displayController: controller)
        }

        return controller
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
