//
//  AddExpenseView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 09/11/2026.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {
    @State private var expenseName = ""
    @State private var selectedCategory = "Food & Drink"
    @State private var expenseAmount = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("ADD EXPENSE")
                .font(.largeTitle)
                .bold()
            Text("EXPENSE NAME")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .bold()
            TextField("Name of expense", text: $expenseName)
            
            Text("CATEGORY")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .bold()
            Picker("Category",selection: $selectedCategory) {
                Label("Food & Drink",systemImage: "fork.knife")
                    .tag("Food & Drink")
                Label("Transport",systemImage: "bus.fill")
                    .tag("Transport")
                Label("Shopping",systemImage: "bag.fill")
                    .tag("Shopping")
                Label("Health",systemImage: "heart.fill")
                    .tag("Health")
                Label("Entertainment",systemImage: "film.fill")
                    .tag("Entertainment")
                Label("Family",systemImage: "person.2.fill")
                    .tag("Family")
                Label("Education",systemImage: "book.fill")
                    .tag("Education")
                Label("Other",systemImage: "tag.fill")
                    .tag("Other")
            }
            .pickerStyle(.menu)
            
            Text("EXPENSE AMOUNT")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .bold()
            HStack{
                Text("£")
                TextField("0.00",text: $expenseAmount)
                    .keyboardType(.decimalPad)
            }
            .font(.title)
            .padding()
            .background(.gray.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Button {
                let cleanedName = expenseName.trimmingCharacters(in: .whitespacesAndNewlines)
                
                guard !cleanedName.isEmpty else {
                    errorMessage = "Enter an expense name."
                    showingError = true
                    return
                }
                
                guard let amount = Double(expenseAmount), amount > 0 else {
                    errorMessage = "Enter an amount greater than £0."
                    showingError = true
                    return
                    
                }
                
                let newExpense = Expense(
                    name: cleanedName,
                    category: selectedCategory,
                    amount: amount,
                    date: Date()
                )
                
                modelContext.insert(newExpense)
                    dismiss()
            } label: {
                Label("Add expense",systemImage: "plus")
            }
            
            
        }
        .padding()
        .alert("Cannot add expense", isPresented: $showingError){
            Button("OK",role: .cancel){ }
        } message: {
            Text(errorMessage)
        }
        
    }
}

#Preview {
    AddExpenseView()
}
