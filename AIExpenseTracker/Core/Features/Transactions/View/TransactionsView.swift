//
//  TransactionsView.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import SwiftUI

struct TransactionsView: View {
    @State private var transactions: [AITransaction] = []
    @State private var showingAdd = false
    @State private var editMode: EditMode = .inactive
    
    var body: some View {
        NavigationStack {
            Group {
                if transactions.isEmpty {
                    VStack(spacing: 16) {
                        ContentUnavailableView(
                            "No Transactions",
                            systemImage: "tray",
                            description: Text(
                                "Add your first transaction to get started!"
                            )
                        )
                        .padding()
                    }
                } else {
                    List {
                        ForEach(transactions) { trans in
                            TransactionRowView(trans: trans)
                        }
                        // 配置刪除處理 action
                        .onDelete(perform: deleteTransactions)
                    }
                }
            }
            .navigationTitle("Transactions")
            .sheet(isPresented: $showingAdd) {
                AddTransactionSheet()
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
                
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button {
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            // ⭐️ 設置 view 的 EditMode
            .environment(\.editMode, $editMode)
            
            .onAppear {
                loadMocks()
            }
        }
    }
}

private extension TransactionsView {
    func deleteTransactions(at offsets: IndexSet) {
        for index in offsets {
            transactions.remove(at: index)
        }
    }
    
    func loadMocks() {
        self.transactions = AITransaction.mocks
    }
}

#Preview {
    TransactionsView()
}
