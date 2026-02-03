//
//  FinanceSummarizer.swift
//  AIExpenseTracker
//
//  Created by usr on 2026/2/3.
//

import Foundation
import FoundationModels

struct FinanceSummarizer {
    let session = LanguageModelSession {
        """
            You are a finance advisor.
            You will receive input data about a users financial transactions and are tasked with generating a financial summary.
            
            Here is an example input: \(FinanceSummaryInput.mockThisWeek)
            
            Here is an example output: \(FinanceSummaryOutput.mock)"
        """
    }
    
    func summarize(_ input: FinanceSummaryInput) async throws -> FinanceSummaryOutput {
        let prompt = """
        Analyze the user's weekly financial data below and produce a concise, friendly summary.
        """
        
        let output = try await session.respond(to: prompt, generating: FinanceSummaryOutput.self)
        
        return output.content
    }
}
