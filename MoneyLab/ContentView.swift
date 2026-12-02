//
//  ContentView.swift
//  MoneyLab
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import SwiftUI
import MoneyCore

struct ContentView: View {
    
    private let formatter = MoneyFormatter(locale: Locale(identifier: "el_GR"))
    
    private let transactions: [MoneyCore.Transaction] = [
        Transaction(amount: Money(amount: 2500, currency: .eur), date: .now, type: .income, category: .salary, note: "Salary"),
        Transaction(amount: Money(amount: 120, currency: .eur), date: .now, type: .expense, category: .groceries, note: "Supermarket"),
        Transaction(amount: Money(amount: 35, currency: .eur), date: .now, type: .expense, category: .dining, note: "Dinner")
    ]
    
    var body: some View {
        let calculator = TransactionCalculator()
        
        let balance = calculator.balance(from: transactions, currency: .eur)
        let income = calculator.totalIncome(from: transactions, currency: .eur)
        let expenses = calculator.totalExpenses(from: transactions, currency: .eur)
        
        VStack(spacing: 20) {
            Text("MoneyLab")
                .font(.largeTitle.bold())
            
            Text("Balance")
                .foregroundStyle(.secondary)
            
            Text(formatter.string(from: balance))
                .font(.title.bold())
            
            HStack(spacing: 30) {
                VStack {
                    Text("Income")
                    Text(formatter.string(from: income))
                        .bold()
                }
                
                VStack {
                    Text("Expenses")
                    Text(formatter.string(from: expenses))
                        .bold()
                }
            }
        }
        .padding()
    }
}
