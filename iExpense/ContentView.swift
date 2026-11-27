//
//  ContentView.swift
//  iExpense
//
//  Created by Bora Kulak on 11/10/2026.
//

import SwiftUI

struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
    let currencyCode: String
    let date: Date

    enum CodingKeys: String, CodingKey {
        case id, name, type, amount, currencyCode, date
    }

    init(id: UUID = UUID(),
         name: String,
         type: String,
         amount: Double,
         currencyCode: String,
         date: Date = Date()
    ){
        self.id = id
        self.name = name
        self.type = type
        self.amount = amount
        self.currencyCode = currencyCode
        self.date = date
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.type = try container.decode(String.self, forKey: .type)
        self.amount = try container.decode(Double.self, forKey: .amount)

        currencyCode = try container.decodeIfPresent(
            String.self,
            forKey: .currencyCode
        ) ?? "USD"

        date = try container.decodeIfPresent(
            Date.self,
            forKey: .date
        ) ?? Date()
    }
}

@Observable
class Expenses {
    private(set) var loadErrorMessage: String?
    private let defaults: UserDefaults
    var items = [ExpenseItem]() {
        didSet {
            guard loadErrorMessage == nil else { return }
            if let encoded = try? JSONEncoder().encode(items) {
                self.defaults.set(encoded, forKey: "Project7Items")
            }

        }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults

        guard let storedValue = defaults.object(forKey: "Project7Items") else { return }

        do {
            guard let data = storedValue as? Data else {
                throw CocoaError(.coderInvalidValue)
            }
            items = try JSONDecoder().decode([ExpenseItem].self, from: data)
        } catch {
            loadErrorMessage = "Your saved expenses could not be opened. To protect them, changes are disabled."
        }
    }

    func remove(ids: Set<UUID>) {
        guard loadErrorMessage == nil else { return }
        items.removeAll { ids.contains($0.id) }
    }
}

enum ExpenseMonth {
    static func items(in month: Date, from items: [ExpenseItem], calendar: Calendar) -> [ExpenseItem] {
        items.filter { calendar.isDate($0.date, equalTo: month, toGranularity: .month) }
            .sorted { $0.date > $1.date }
    }

    static func ids(at offsets: IndexSet, in displayedItems: [ExpenseItem]) -> Set<UUID> {
        Set(offsets.compactMap { index in
            displayedItems.indices.contains(index) ? displayedItems[index].id : nil
        })
    }

    static func totals(for items: [ExpenseItem]) -> [String: Decimal] {
        var result: [String: Decimal] = [:]
        for item in items {
            guard let value = Decimal(string: String(item.amount), locale: Locale(identifier: "en_US_POSIX"))
            else { continue }
            result[item.currencyCode, default: 0] += value
        }
        return result
    }
}
