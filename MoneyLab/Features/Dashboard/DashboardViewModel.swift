//
//  DashboardViewModel.swift
//  MoneyLab
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation
import MoneyCore

@Observable
final class DashboardViewModel {
    let transactions: [MoneyTransaction]

    private let calculator = TransactionCalculator()
    private let formatter = MoneyFormatter(locale: Locale(identifier: "el_GR"))

    init(transactions: [MoneyTransaction] = SampleTransactions.all) {
        self.transactions = transactions
    }

    var balance: Money {
        calculator.balance(from: transactions, currency: .eur)
    }

    var income: Money {
        calculator.totalIncome(from: transactions, currency: .eur)
    }

    var expenses: Money {
        calculator.totalExpenses(from: transactions, currency: .eur)
    }

    func formatted(_ money: Money) -> String {
        formatter.string(from: money)
    }
}
