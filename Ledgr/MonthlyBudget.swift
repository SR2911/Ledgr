//
//  MonthlyBudget.swift
//  Ledgr
//
//  Created by Saahil Rahman on 21/12/2026.
//

import Foundation
import SwiftData

@Model
final class MonthlyBudget {
    var month: Date
    var amount: Double
    
    init(month: Date = .now, amount: Double) {
        self.month = month
        self.amount = amount
    }
}
