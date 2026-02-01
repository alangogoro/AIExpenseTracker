//
//  TransactionRowView.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import SwiftUI

struct TransactionRowView: View {
    let trans: AITransaction
    
    var body: some View {
        HStack {
            CategoryIcon(category: trans.category)
            
            VStack(alignment: .leading) {
                Text(trans.merchant)
                    .font(.headline)
                
                Text(trans.category.displayName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text("$\(trans.amount)")
                    .font(.headline)
                
                Text(trans.date.formatted())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    TransactionRowView(trans: AITransaction.mocks[0])
}
