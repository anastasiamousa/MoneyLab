//
//  DashboardView.swift
//  MoneyLab
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import SwiftUI
import MoneyCore

struct DashboardView: View {
    
    @State private var viewModel = DashboardViewModel()

    private let formatter = MoneyFormatter(locale: Locale(identifier: "el_GR"))

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    balanceSection
                    summarySection
                    recentTransactionsSection
                }
                .padding()
            }
            .navigationTitle("MoneyLab")
        }
    }

    private var balanceSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Balance")
                .foregroundStyle(.secondary)

            Text(viewModel.formatted(viewModel.balance))
                .font(.largeTitle.bold())
        }
    }

    private var summarySection: some View {
        HStack(spacing: 16) {
            summaryCard(title: "Income", value: viewModel.formatted(viewModel.income))
            summaryCard(title: "Expenses", value: viewModel.formatted(viewModel.expenses))
        }
    }

    private var recentTransactionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Transactions")
                .font(.title2.bold())

            ForEach(viewModel.transactions) { transaction in
                TransactionRow(transaction: transaction, formatter: formatter)

                Divider()
            }
        }
    }

    private func summaryCard(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
