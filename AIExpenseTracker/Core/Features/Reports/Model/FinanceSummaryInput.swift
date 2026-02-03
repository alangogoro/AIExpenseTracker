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
    let totalByCategory: [AITransaction.Category: Double]
    let flaggedCategories: [AITransaction.Category: Double]
    let topMerchants: [String: Double]
}

extension FinanceSummaryInput {
    static var mockThisWeek: FinanceSummaryInput {
        
    }
}
