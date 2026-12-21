//
//  ContentView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 19/08/2026 - 21/05/2027
//
import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query private var budgets: [MonthlyBudget]
    @State private var showingAddExpense = false
    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]
    private var budgetAmount: Double {
        budgets.first(where: {
            Calendar.current.isDate(
                $0.month,
                equalTo: Date(),
                toGranularity: .month
            )
        })?.amount ?? 0
    }
    private var currentMonthExpenses: [Expense] {
        expenses.filter {
            Calendar.current.isDate(
                $0.date,
                equalTo: Date(),
                toGranularity: .month
            )
        }
    }
    
    private var totalSpent: Double {
        currentMonthExpenses.reduce(0) { total, expense in total + expense.amount
        }
    }
    
    private var remainingAmount: Double {
        budgetAmount - totalSpent
    }
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 10){
                VStack(alignment: .leading, spacing: 5) { // First Vertical Stack
                    Text("Welcome, Saahil")
                        .font(.subheadline) // makes the font subheading style
                        .foregroundStyle(.secondary) // makes it lighter, softer and less prominent
                    Text("LEDGR")
                        .font(.largeTitle)
                        .bold()
                    
                }
                VStack(alignment: .leading){ // Budget Overview Vertical Stack
                    Text("THIS MONTH")
                        .font(.footnote)// style of text
                        .foregroundStyle(.secondary) // lighter
                        .bold() //bold text
                    
                    Text(remainingAmount, format: .currency(code: "GBP"))
                        .font(.system(size: 60)) // size of text
                    
                    Text("Remaining for this month")
                        .font(.footnote) // style of text
                        .foregroundStyle(.secondary) //style of text
                    
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(red: 0.855, green: 0.969, blue: 0.863)) //RGB value for Mint Green
                .clipShape(RoundedRectangle(cornerRadius: 22)) // Rounded the border
                
                
                Button {
                    showingAddExpense = true
                } label: {
                    Label("Add expense",systemImage: "plus")
                }
                
                
                Text("RECENT SPENDING")
                    .font(.system(size: 20)) // size of text
                
                if currentMonthExpenses.isEmpty {
                    Text("No expenses yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(currentMonthExpenses.sorted { $0.date > $1.date}) { expense in
                        HStack {
                            CategoryIcon(category: expense.category) // the icon for the category
                            
                            VStack(alignment: .leading) {
                                Text(expense.name)
                                
                                Text(expense.category)
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            
                            Text(expense.amount, format: .currency(code: "GBP"))
                        }
                        
                        Divider()
                    }
                }
                
    
            }
            .frame(maxWidth: .infinity, alignment: .leading) // Use as much space as allowed.
            .padding()
        }
        .sheet(isPresented: $showingAddExpense) {
            AddExpenseView()
            
            
        }
    }
}


#Preview{
    DashboardView()
}
