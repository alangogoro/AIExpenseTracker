//
//  FinanceSummaryOutput.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/3.
//

import FoundationModels

@Generable
struct FinanceSummaryOutput {
    @Guide(description: "An overview of the finance summary output")
    var overview: String
    
    @Guide(description: "3-5 bullets highlighting trends, spikes, or category/merchat insights")
    var keyInsights: [String]
    
    @Guide(description: "2-3 specific, practical recommendations tied to the week's data")
    var recommendations: [String]
}
