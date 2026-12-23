//
//  CategoryIcon.swift
//  Ledgr
//
//  Created by Saahil Rahman on 20/12/2026.
//

import SwiftUI

struct CategoryIcon: View {
    let category: String
    
    var body: some View {
        Image(systemName: iconName)
            .font(.title3)
            .frame(width: 42, height: 42)
            .background(backgroundColor)
            .clipShape(Circle())
        
    }
    
    private var iconName: String {
        switch category {
        case "Food & Drink":
            "fork.knife"
        case "Transport":
            "bus.fill"
        case "Shopping":
            "bag.fill"
        case "Health":
            "heart.fill"
        case "Entertainment":
            "film.fill"
        case "Family":
            "person.2.fill"
        case "Education":
            "book.fill"
        default:
            "tag.fill"
        }
    }
    
    private var backgroundColor: Color {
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
            .gray.opacity(0.15)
        }
    }
    
}

#Preview {
    CategoryIcon(category: "Food & Drink")
}
