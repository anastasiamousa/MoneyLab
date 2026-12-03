//
//  TransactionRow.swift
//  MoneyLab
//
//  Created by Mousa, Anastasia on 3/12/26.
//

import SwiftUI
import MoneyCore

struct TransactionRow: View {
    
    let transaction: MoneyTransaction
    let formatter: MoneyFormatter

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.note ?? transaction.category.rawValue.capitalized)
                    .font(.headline)

                Text(transaction.category.rawValue.capitalized)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(formattedAmount)
                .fontWeight(.semibold)
        }
        .padding(.vertical, 6)
    }

    private var formattedAmount: String {
        let value = formatter.string(from: transaction.amount)

        return transaction.type == .expense
            ? "-\(value)"
            : "+\(value)"
    }
}
