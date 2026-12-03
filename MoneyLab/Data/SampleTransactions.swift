//
//  SampleTransactions.swift
//  MoneyLab
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import Foundation
import MoneyCore

enum SampleTransactions {
    static let all: [MoneyTransaction] = [
        MoneyTransaction(amount: Money(amount: 2500, currency: .eur), date: .now, type: .income, category: .salary, note: "Salary"),
        MoneyTransaction(amount: Money(amount: 120, currency: .eur), date: .now, type: .expense, category: .groceries, note: "Supermarket"),
        MoneyTransaction(amount: Money(amount: 35, currency: .eur), date: .now, type: .expense, category: .dining, note: "Dinner"),
        MoneyTransaction(amount: Money(amount: 28.50, currency: .eur), date: .now, type: .expense, category: .transport, note: "Transport"),
        MoneyTransaction(amount: Money(amount: 85, currency: .eur), date: .now, type: .expense, category: .bills, note: "Electricity")
    ]
}
