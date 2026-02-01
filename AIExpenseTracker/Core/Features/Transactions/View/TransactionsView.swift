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
                    }
                }
            }
            .navigationTitle("Transactions")
            .sheet(isPresented: $showingAdd, content: {
                Text("Add transaction here...")
            })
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
            .onAppear {
                loadMocks()
            }
        }
    }
}

private extension TransactionsView {
    func loadMocks() {
        self.transactions = AITransaction.mocks
    }
}

#Preview {
    TransactionsView()
}
