import SwiftData
//
//  DashboardView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 19/08/2026 - 21/05/2027
//
import SwiftUI

struct DashboardView: View {
    @Query private var budgets: [MonthlyBudget]
    @State private var showingAddExpense = false
    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]
    @State private var selectedBudgetPeriod = "Monthly"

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
    private var todayExpenses: [Expense] {
        expenses.filter { expense in
            Calendar.current.isDateInToday(expense.date)
        }
    }

    private var currentWeekExpenses: [Expense] {
        guard
            let week = Calendar.current.dateInterval(
                of: .weekOfYear,
                for: Date()
            )
        else {
            return []
        }

        return expenses.filter { expense in
            week.contains(expense.date)
        }
    }

    private var selectedPeriodSpent: Double {
        let periodExpenses: [Expense]

        switch selectedBudgetPeriod {
        case "Daily":
            periodExpenses = todayExpenses
        case "Weekly":
            periodExpenses = currentWeekExpenses
        default:
            periodExpenses = currentMonthExpenses
        }

        return periodExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }

    private var selectedRemainingAmount: Double {
        selectedBudgetAmount - selectedPeriodSpent
    }

    private var remainingLabel: String {
        switch selectedBudgetPeriod {
        case "Daily":
            "Remaining today"
        case "Weekly":
            "Remaining this week"
        default:
            "Remaining this month"
        }
    }

    private var totalSpent: Double {
        currentMonthExpenses.reduce(0) { total, expense in
            total + expense.amount
        }
    }

    private var remainingAmount: Double {
        budgetAmount - totalSpent
    }

    private var daysInCurrentMonth: Int {
        Calendar.current.range(
            of: .day,
            in: .month,
            for: Date()
        )?.count ?? 30
    }

    private var dailyBudget: Double {
        budgetAmount / Double(daysInCurrentMonth)
    }

    private var weeklyBudget: Double {
        dailyBudget * 7
    }

    private var selectedBudgetAmount: Double {
        switch selectedBudgetPeriod {
        case "Daily":
            dailyBudget
        case "Weekly":
            weeklyBudget
        default:
            budgetAmount
        }
    }
    @AppStorage("username") private var username = "Saahil"
    @AppStorage("highContrast") private var highContrast = false
    @Environment(\.colorScheme) private var colorScheme
    
    
    private var cardBackground: Color {
        if highContrast {
            return colorScheme == .dark ? .black: .white
        }
        
        return colorScheme == .dark
        ? Color(red: 0.10, green: 0.23, blue: 0.16)
        : Color(red: 0.855, green: 0.969, blue: 0.863)
    } //RGB value for Mint Green / Ternary Operator for choosing between High Contrast mode and off.
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                VStack(alignment: .leading, spacing: 5) {  // First Vertical Stack
                    Text("Welcome, \(username)")
                        .font(.subheadline)  // makes the font subheading style
                        .foregroundStyle(.secondary)  // makes it lighter, softer and less prominent
                    Text("LEDGR")
                        .font(.largeTitle)
                        .bold()

                }
                VStack(alignment: .leading) {  // Budget Overview Vertical Stack
                    Picker("Budget period", selection: $selectedBudgetPeriod) {
                        Text("Daily").tag("Daily")
                        Text("Weekly").tag("Weekly")
                        Text("Monthly").tag("Monthly")
                    }
                    .pickerStyle(.segmented)

                    Text(
                        selectedRemainingAmount,
                        format: .currency(code: "GBP"))
                            .font(.system(size:60))
                            .foregroundStyle(colorScheme == .dark ? Color.white : Color.black)

                    Text(remainingLabel)
                        .font(.footnote)
                        .foregroundStyle(colorScheme == .dark ? Color.white : Color.black)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 22))  // Rounded the border
                
                .overlay {
                    if highContrast {
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(
                                colorScheme == .dark ? Color.white : Color.black, lineWidth: 2
                            )
                    }
                }

                Button {
                    showingAddExpense = true
                } label: {
                    Label("Add expense", systemImage: "plus")
                }

                Text("RECENT SPENDING")
                    .font(.system(size: 20))  // size of text

                if currentMonthExpenses.isEmpty {
                    Text("No expenses yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(currentMonthExpenses.sorted { $0.date > $1.date }) {
                        expense in
                        HStack {
                            CategoryIcon(category: expense.category)  // the icon for the category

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
            .frame(maxWidth: .infinity, alignment: .leading)  // Use as much space as allowed.
            .padding()
        }
        .sheet(isPresented: $showingAddExpense) {
            AddExpenseView()

        }
    }
}

#Preview {
    DashboardView()
}
