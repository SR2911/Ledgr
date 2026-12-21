//
//  TrendsView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 21/12/2026.
//

import SwiftUI
import SwiftData

struct TrendsView: View {
    @Query(sort: \Expense.date, order: .reverse)
    private var expenses: [Expense]
    var body: some View {
        Text("TRENDS")
            .font(.largeTitle)
            .bold()
            .padding()
    }
}

#Preview {
    TrendsView()
}
