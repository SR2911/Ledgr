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
            MainView()
        }
        .modelContainer(for: [Expense.self, MonthlyBudget.self])
    }
}

struct MainView: View{
    @AppStorage("appearance") private var appearance = "System"
    
    private var preferredScheme: ColorScheme? {
        switch appearance {
        case "Light": .light
        case "Dark": .dark
        default: nil
        }
    }
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                DashboardView()
            }

            Tab("Trends", systemImage: "chart.line.uptrend.xyaxis") {
                TrendsView()
            }

            Tab("Split", systemImage: "percent") {
                SplitView()
            }

            Tab("Budget", systemImage: "wallet.bifold") {
                BudgetView()
            }

            Tab("Settings", systemImage: "gearshape") {
                SettingsView()
            }
        }
        .preferredColorScheme(preferredScheme)
    }
}

