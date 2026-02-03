//
//  TransactionsView.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import SwiftUI
import SwiftData

struct TransactionsView: View {
    // ⭐️ SwiftData - ModelContext
    @Environment(\.modelContext) private var context
    // SwiftData - Query
    // 從 Container 請求查詢出 `AITransaction` 資料
    @Query(
        FetchDescriptor<AITransaction>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
    ) private var transactions: [AITransaction]
    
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
            
            /*.onAppear {
                loadMocks()
            }*/
        }
    }
}

private extension TransactionsView {
    func deleteTransactions(at offsets: IndexSet) {
        for index in offsets {
            let trans = transactions[index]
            context.delete(trans)
        }
    }
    
    func loadMocks() {
        let transactions = AITransaction.mocks
        
        for trans in transactions {
            context.insert(trans)
        }
    }
}

#Preview {
    TransactionsView()
}
