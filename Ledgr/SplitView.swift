//
//  SplitView.swift
//  Ledgr
//
//  Created by Saahil Rahman on 23/12/2026.
//

import SwiftUI

struct SplitView: View {
    @State private var totalAmount = ""
    @State private var peopleCount = 2
    private var splitInPence: (share: Int, extraPennyCount: Int)? {
        guard let amount = Double(totalAmount), amount > 0 else { return nil
        }
        
        let totalPence = Int((amount * 100).rounded())
        
        return (
            share: totalPence / peopleCount,
            extraPennyCount: totalPence % peopleCount
        )
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("SPLIT CALCULATOR")
                .font(.largeTitle)
                .bold()
            
            Text("TOTAL BILL")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .bold()
            
            HStack {
                Text("£")
                
                TextField("0.00", text: $totalAmount)
                    .keyboardType(.decimalPad)
            }
            .font(.title)
            .padding()
            .background(.gray.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            
            Stepper("People: \(peopleCount)", value: $peopleCount, in: 2...20)
            
            if let split = splitInPence {
                Text("Each person pays at least")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(
                    Double(split.share) / 100,
                    format: .currency(code: "GBP")
                )
                .font(.largeTitle)
                .bold()
                
                if split.extraPennyCount > 0 {
                    Text("\(split.extraPennyCount) person(s) pays 1p extra")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } else {
                Text("Enter an amount greater than £0 to see the split.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            
        }
        .padding()
    }
        
}

#Preview {
    SplitView()
}
