//
//  AddTransactionSheet.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/2.
//

import SwiftUI
import SwiftData

struct AddTransactionSheet: View {
    @Environment(\.modelContext) private var context
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var merchant: String = ""
    @State private var amountString: String = ""
    @State private var date: Date = .now
    @State private var category: AITransaction.Category = .other
    @State private var isSubscription: Bool = false
    @State private var notes: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Detail") {
                    TextField("Merchant", text: $merchant)
                    
                    TextField("Amount", text: $amountString)
                        .keyboardType(.decimalPad)
                    
                    DatePicker("Date", selection: $date, displayedComponents: [.date])
                    
                    // ⭐️ 設置 Picker
                    Picker("Category", selection: $category) {
                        ForEach(AITransaction.Category.allCases) { cat in
                            Text(cat.displayName)
                                .tag(cat)
                        }
                    }
                    // 設置 Toggle
                    Toggle("Subscribed", isOn: $isSubscription)
                }
                
                Section("notes") {
                    // ⭐️ 設置顯示多行的 TextField
                    TextField("Optional notes", text: $notes, axis: .vertical)
                        .lineLimit(3, reservesSpace: true)
                }
            }
            .navigationTitle("Add Transaction")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        saveTransaction()
                    }
                }
            }
        }
    }
}

private extension AddTransactionSheet {
    func saveTransaction() {
        guard let amount = Double(amountString), amount >= 0 else { return }
        
        let trans = AITransaction(id: UUID(),
                                  amount: amount,
                                  date: date,
                                  merchant: merchant,
                                  category: category,
                                  isSubscription: isSubscription,
                                  notes: notes.isEmpty ? nil : notes)
        
        context.insert(trans)
        
        dismiss()
    }
}

#Preview {
    AddTransactionSheet()
}
