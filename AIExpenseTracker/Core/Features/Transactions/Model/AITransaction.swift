//
//  AITransaction.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/1.
//

import Foundation
import SwiftUI
import SwiftData

@Model
final class AITransaction: Identifiable {
    var id: UUID
    var amount: Double
    var date: Date
    var merchant: String
    var category: Category
    var isSubscription: Bool
    var notes: String?
    
    enum Category: String, Codable, CaseIterable, Identifiable {
        case groceries
        case dining
        case transport
        case shopping
        case entertainment
        case utilities
        case health
        case travel
        case subscriptions
        case other
        
        var id: String { rawValue }
        
        var displayName: String {
            switch self {
            case .groceries: return "Groceries"
            case .dining: return "Dining"
            case .transport: return "Transport"
            case .shopping: return "Shopping"
            case .entertainment: return "Entertainment"
            case .utilities: return "Utilities"
            case .health: return "Health"
            case .travel: return "Travel"
            case .subscriptions: return "Subscriptions"
            case .other: return "Other"
            }
        }
        
        var iconInfo: (symbol: String, color: Color) {
            switch self {
            case .groceries: return ("cart.fill", .green)
            case .dining: return ("fork.knife.circle.fill", .orange)
            case .transport: return ("car.fill", .blue)
            case .shopping: return ("bag.fill", .purple)
            case .entertainment: return ("film.fill", .pink)
            case .utilities: return ("bolt.fill", .yellow)
            case .health: return ("heart.fill", .red)
            case .travel: return ("airplane", .teal)
            case .subscriptions: return ("repeat.circle.fill", .indigo)
            case .other: return ("ellipsis.circle.fill", .gray)
            }
        }
    }
    
    init(id: UUID = UUID(),
         amount: Double,
         date: Date,
         merchant: String,
         category: Category,
         isSubscription: Bool,
         notes: String? = nil) {
        self.id = id
        self.amount = amount
        self.date = date
        self.merchant = merchant
        self.category = category
        self.isSubscription = isSubscription
        self.notes = notes
    }
    
    static var mocks: [AITransaction] {
        [
            .make(amount: 12.99, daysAgo: 0, merchant: "Starbucks", category: .dining, notes: "Latte and Moffin"),
            .make(amount: 49, daysAgo: 3, merchant: "Uber", category: .transport),
            .make(amount: 15, merchant: "Netflix", category: .subscriptions, isSubscription: true)
        ]
    }
    
    static func make(id: UUID = UUID(),
                     amount: Double,
                     daysAgo: Int = 0,
                     merchant: String,
                     category: Category,
                     isSubscription: Bool = false,
                     notes: String? = nil) -> AITransaction {
        AITransaction(id: id, amount: amount, date: Calendar.current.date(byAdding: .day, value: -daysAgo, to: Date()) ?? Date(), merchant: merchant, category: category, isSubscription: isSubscription, notes: notes)
    }
}
