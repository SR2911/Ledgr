//
//  BudgetView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 09/11/2026.
//

import SwiftUI
import SwiftData

struct BudgetView: View {
    @Query private var budgets: [MonthlyBudget]
    @State private var monthlyAmount = ""
    @Environment(\.modelContext) private var modelContext
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 5){
                Text("BUDGET")
                    .font(.largeTitle)
                    .bold()
                Text("Set the amount you have available this month")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
            }
            Text("MONTHLY AMOUNT")
                .font(.footnote)// style of text
                .foregroundStyle(.secondary) // lighter
                .bold() //bold text
            HStack{
                Text("£")
                TextField("0.00",text: $monthlyAmount)
                    .keyboardType(.decimalPad)
            }
            .font(.title)
            .padding()
            .background(.gray.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Button("Save budget") {
                guard let amount = Double(monthlyAmount), amount > 0 else {
                    return
                }
                
                if let currentBudget = budgets.first(where: {
                    Calendar.current.isDate(
                        $0.month,
                        equalTo: Date(),
                        toGranularity: .month
                    )
                }) {
                    currentBudget.amount = amount
                } else {
                    modelContext.insert(MonthlyBudget(amount: amount))
                }
            }
        }
        .padding()
        
        .onAppear {
            if let currentBudget = budgets.first(where: {
                Calendar.current.isDate(
                    $0.month,
                    equalTo: Date(),
                    toGranularity: .month
                    
                )
            }) {
                monthlyAmount = String(currentBudget.amount)
            }
        }
    }
}
#Preview {
    BudgetView()
}
