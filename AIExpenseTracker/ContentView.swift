//
//  ContentView.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            TransactionsView()
                .tabItem {
                    Label("Transactions", systemImage: "list.bullet.rectangle")
                }
            
            ReportsView()
                .tabItem {
                    Label("Reports", systemImage: "doc.text.magnifyingglass")
                }
        }
    }
}

#Preview {
    ContentView()
}
