//
//  Expense.swift
//  Ledgr
//
//  Created by Saahil Rahman on 09/11/2026.
//

import Foundation
import SwiftData


@Model
final class Expense {
    var id: UUID
    var name: String
    var category: String
    var amount: Double
    var date: Date
    
    init(
        id: UUID = UUID(),
        name: String,
        category: String,
        amount: Double,
        date: Date = .now
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.amount = amount
        self.date = date
    }
    
   
}
