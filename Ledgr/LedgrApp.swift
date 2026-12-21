//
//  LedgrApp.swift
//  Ledgr
//
//  Created by Saahil Rahman on 19/08/2026.
//

import SwiftUI
import SwiftData

@main
struct LedgrApp: App {
    var body: some Scene {
        WindowGroup {
            TabView{
                DashboardView()
                    .tabItem{
                        Label("Home" , systemImage: "house")
                    }
                TrendsView()
                    .tabItem{
                        Label("Trends", systemImage: "chart.line.uptrend.xyaxis")
                    }
                Text("Split")
                    .tabItem{
                        Label("Split", systemImage: "percent")
                    }
                BudgetView()
                    .tabItem{
                        Label("Budget", systemImage: "wallet.bifold")
                    }
                Text("Settings")
                    .tabItem {
                        Label("Settings",systemImage: "gearshape")
                    }
            }
        }
        .modelContainer(for: [Expense.self, MonthlyBudget.self])
    }
}
