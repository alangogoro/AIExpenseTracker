//
//  FinanceSummaryInput.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/3.
//

import Foundation

struct FinanceSummaryInput {
    let startDate: Date
    let endDate: Date
    let totalSpent: Double
    let totalsByCategory: [AITransaction.Category: Double]
    let flaggedCategories: [AITransaction.Category: Double]
    let topMerchants: [String: Double]
    
    init(startDate: Date, endDate: Date, totalSpent: Double, totalsByCategory: [AITransaction.Category : Double], flaggedCategories: [AITransaction.Category : Double], topMerchants: [String : Double]) {
        self.startDate = startDate
        self.endDate = endDate
        self.totalSpent = totalSpent
        self.totalsByCategory = totalsByCategory
        self.flaggedCategories = flaggedCategories
        self.topMerchants = topMerchants
    }
    
    init(from transactions: [AITransaction]) {
        var categoryTotals: [AITransaction.Category: Double] = [:]
        var merchantTotals: [String: Double] = [:]
        var spendAccumulator: Double = 0
        
        if let minDate = transactions.map({ $0.date }).min(),
           let maxDate = transactions.map({ $0.date }).max() {
            self.startDate = minDate
            self.endDate = maxDate
        } else {
            let now = Date()
            self.startDate = now
            self.endDate = now
        }
        
        for trans in transactions {
            let amount = trans.amount
            
            spendAccumulator += amount
            categoryTotals[trans.category, default: 0] += amount
            
            let merchant = trans.merchant
            merchantTotals[merchant, default: 0] += amount
        }
        
        self.totalSpent = spendAccumulator
        self.totalsByCategory = categoryTotals
        self.topMerchants = merchantTotals
        
        let catValues = Array(categoryTotals.values)
        let avg = (catValues.reduce(0, +) / Double(catValues.count))
        
        self.flaggedCategories = categoryTotals.filter { $0.value > avg }
    }
}

extension FinanceSummaryInput {
    static var mockThisWeek: FinanceSummaryInput {
        let calendar = Calendar.current
        let now = Date()
        
        let weekComponents = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: now)
        let startOfWeek = calendar.date(from: weekComponents) ?? now
        
        // Compute end of week as the last moment of the 7th day
        let endOfWeekBase = calendar.date(byAdding: .day, value: 6, to: startOfWeek) ?? now
        let endOfWeek = calendar.date(bySettingHour: 23, minute: 59, second: 59, of: endOfWeekBase) ?? now
        
        let totalsByCategory: [AITransaction.Category: Double] = [
            .groceries: 124.83,
            .dining: 86.40,
            .transport: 42.75,
            .entertainment: 59.99,
            .utilities: 90.12,
            .shopping: 133.27
        ]
        
        let flaggedCategories: [AITransaction.Category: Double] = [
            .shopping: 133.27,
            .dining: 86.40
        ]
        
        return FinanceSummaryInput(
            startDate: startOfWeek,
            endDate: endOfWeek,
            totalSpent: 537.36,
            totalsByCategory: totalsByCategory,
            flaggedCategories: flaggedCategories,
            topMerchants: ["Amazon Shopping": 129.99]
        )
    }
}
