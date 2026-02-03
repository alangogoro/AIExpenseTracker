//
//  AIExpenseTrackerApp.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import SwiftUI
import SwiftData

@main
struct AIExpenseTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
    
    // ⭐️ SwiftData - ModelContainer
    private var sharedModelContainer: ModelContainer = {
        // 定義 Container 內的資料類型
        let schema = Schema([AITransaction.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }()
}
