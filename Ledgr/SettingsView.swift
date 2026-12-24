//
//  SettingsView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 24/12/2026.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("username") private var username = "Saahil"
    @AppStorage("appearance") private var appearance = "System"
    @AppStorage("highContrast") private var highContrast = false
    @Environment(\.colorScheme) private var colorScheme
    var body: some View {
        Text("SETTINGS")
            .font(.largeTitle)
            .bold()
            .padding()
    
        Form {
            Section("Profile") {
                TextField("Display name", text: $username)
            }
            Section("Appearance"){
                Text("Selected: \(appearance)")
                
                Text(colorScheme == .dark ? "Current scheme: Dark" : "Current scheme: Light")
                Picker("Theme",selection: $appearance) {
                    Text("System").tag("System")
                    Text("Light").tag("Light")
                    Text("Dark").tag("Dark")
                }
                .pickerStyle(.segmented)
            }
            Section("Accessibility"){
                Toggle("High contrast", isOn: $highContrast)
            }
        }
    }
    
        
}

#Preview {
    SettingsView()
}
