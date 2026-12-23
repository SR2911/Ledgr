//
//  TrendsView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 21/12/2026.
//

import Charts
import SwiftData
import SwiftUI

struct TrendsView: View {
    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]
    private var currentMonthExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDate(
                expense.date,
                equalTo: Date(),
                toGranularity: .month
            )
        }
    }
    private var totalSpent: Double {
        currentMonthExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }
    private var categoryTotals: [CategoryTotal] {
        let groupedExpenses = Dictionary(
            grouping: currentMonthExpenses,
            by: \.category
        )

        return groupedExpenses.map { entry in
            CategoryTotal(
                category: entry.key,
                total: entry.value.reduce(0) { sum, expense in
                    sum + expense.amount
                }
            )
        }
    }
    private var topCategory: CategoryTotal? {
        categoryTotals.max { first, second in
            first.total < second.total
        }
    }
    
    private func categoryColor(for category: String) -> Color {
        switch category {
        case "Food & Drink":
            Color(red: 0.855, green: 0.969, blue: 0.863)
        case "Transport":
            Color(red: 0.333, green: 0.796, blue: 0.949)
        case "Shopping":
            .purple
        case "Health":
            .red
        case "Entertainment":
            .orange
        case "Family":
            .pink
        case "Education":
            .yellow
        default:
            .gray
        }
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("TRENDS")
                .font(.largeTitle)
                .bold()
            VStack(alignment: .leading, spacing: 8) {
                Text("Spent this month")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(totalSpent, format: .currency(code: "GBP"))
                    .font(.largeTitle)
                    .bold()

                Text("\(currentMonthExpenses.count) expenses")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
            
            Chart(categoryTotals) { item in
                BarMark(
                    x: .value("Category", item.category),
                    y: .value("Amount", item.total)
                )
                .foregroundStyle(categoryColor(for: item.category))
                
            }
            .frame(height: 240)
            
            if let topCategory = topCategory {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Highest spending category")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    Text(topCategory.category)
                        .font(.headline)
                    
                    Text(topCategory.total, format: .currency(code: "GBP"))
                        .font(.title3)
                        .bold()
                    
                }
            }
        }
        .padding()
    }
}

struct CategoryTotal: Identifiable {
    let category: String
    let total: Double

    var id: String { category }
}

#Preview {
    TrendsView()
}
