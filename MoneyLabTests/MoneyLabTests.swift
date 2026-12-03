//
//  MoneyLabTests.swift
//  MoneyLabTests
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import XCTest
import MoneyCore
@testable import MoneyLab

final class MoneyLabTests: XCTestCase {

    func testDashboardViewModelCalculatesSummary() {
        let transactions = [
            MoneyTransaction(amount: Money(amount: 1000, currency: .eur), date: .now, type: .income, category: .salary),
            MoneyTransaction(amount: Money(amount: 200, currency: .eur), date: .now, type: .expense, category: .groceries)
        ]

        let viewModel = DashboardViewModel(transactions: transactions)

        XCTAssertEqual(viewModel.balance.amount, 800)
        XCTAssertEqual(viewModel.income.amount, 1000)
        XCTAssertEqual(viewModel.expenses.amount, 200)
    }
    
    func testDashboardViewModelHandlesEmptyTransactions() {
        let viewModel = DashboardViewModel(transactions: [])

        XCTAssertEqual(viewModel.balance.amount, 0)
        XCTAssertEqual(viewModel.income.amount, 0)
        XCTAssertEqual(viewModel.expenses.amount, 0)
    }
}
