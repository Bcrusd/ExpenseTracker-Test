import Foundation
import Testing
@testable import iExpense

@MainActor
struct iExpenseTests {
    @Test func moneyInputUsesLocaleAndRejectsInvalidEdits() {
        let turkish = Locale(identifier: "tr_TR")
        let english = Locale(identifier: "en_US")
        let arabic = Locale(identifier: "ar_EG")
        #expect(MoneyInput.amount(from: "12,50", locale: turkish) == 12.5)
        #expect(MoneyInput.amount(from: "12.50", locale: english) == 12.5)
        #expect(MoneyInput.amount(from: "١٢٫٥٠", locale: arabic) == 12.5)
        #expect(MoneyInput.amount(from: "12,50", locale: english) == nil)
        #expect(MoneyInput.amount(from: "12abc", locale: english) == nil)
        #expect(MoneyInput.amount(from: "12.555", locale: english) == nil)
        #expect(MoneyInput.amount(from: "0", locale: english) == nil)
    }

    @Test func csvEscapesQuotesAndSpreadsheetFormulas() {
        #expect(ExpenseCSV.cell("Coffee, large") == "\"Coffee, large\"")
        #expect(ExpenseCSV.cell("Coffee \"large\"") == "\"Coffee \"\"large\"\"\"")
        #expect(ExpenseCSV.cell("  =2+2") == "\"'  =2+2\"")
    }

    @Test func receiptSuggestionRequiresAnUnambiguousLabeledTotal() {
        #expect(ReceiptTotal.suggestion(in: ["ARA TOPLAM 100,00", "GENEL TOPLAM ₺1.234,56"]) == 1234.56)
        #expect(ReceiptTotal.suggestion(in: ["Subtotal $10.00", "Total: $12.50"]) == 12.5)
        #expect(ReceiptTotal.suggestion(in: ["Subtotal 9.00", "Tax 1.00"]) == nil)
        #expect(ReceiptTotal.suggestion(in: ["TOTAL 12.50", "AMOUNT DUE 15.00"]) == nil)
    }

    @Test func monthFilterKeepsTheYearAndDeletionUsesVisibleIdentity() throws {
        let suiteName = "iExpenseTests-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }

        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        func expense(year: Int, month: Int, day: Int) throws -> ExpenseItem {
            let date = try #require(calendar.date(from: DateComponents(year: year, month: month, day: day)))
            return ExpenseItem(name: "Coffee", type: "Personal", amount: 10, currencyCode: "TRY", date: date)
        }

        let otherYear = try expense(year: 2025, month: 11, day: 20)
        let otherMonth = try expense(year: 2026, month: 10, day: 20)
        let older = try expense(year: 2026, month: 11, day: 1)
        let newer = try expense(year: 2026, month: 11, day: 20)
        let expenses = Expenses(defaults: defaults)
        expenses.items = [otherYear, older, otherMonth, newer]

        let visible = ExpenseMonth.items(in: newer.date, from: expenses.items, calendar: calendar)
        #expect(visible.map(\.id) == [newer.id, older.id])

        expenses.remove(ids: ExpenseMonth.ids(at: IndexSet(integer: 0), in: visible))
        #expect(Expenses(defaults: defaults).items.map(\.id) == [otherYear.id, older.id, otherMonth.id])
    }

    @Test func monthlyTotalsDoNotMixCurrencies() {
        let items = [
            ExpenseItem(name: "Coffee", type: "Personal", amount: 0.1, currencyCode: "TRY"),
            ExpenseItem(name: "Tea", type: "Personal", amount: 0.2, currencyCode: "TRY"),
            ExpenseItem(name: "Lunch", type: "Personal", amount: 12, currencyCode: "USD")
        ]

        let totals = ExpenseMonth.totals(for: items)
        #expect(totals.count == 2)
        #expect(totals["TRY"] == Decimal(3) / Decimal(10))
        #expect(totals["USD"] == 12)
    }

    @Test func expenseRoundTripPreservesFields() throws {
        let fixedDate = Date(timeIntervalSince1970: 1_700_000_000)

        let item = ExpenseItem(name: "Coffee", type: "Personal", amount: 12.5, currencyCode: "TRY", date: fixedDate)
        let data = try JSONEncoder().encode(item)
        let decoded = try JSONDecoder().decode(ExpenseItem.self, from: data)


        #expect(decoded.id == item.id)
        #expect(decoded.name == item.name)
        #expect(decoded.type == item.type)
        #expect(decoded.amount == item.amount)
        #expect(decoded.currencyCode == "TRY")
        #expect(decoded.date == fixedDate)
    }

    @Test func oldExpenseWithoutCurrencyUsesUSD() throws {
        let json = """
        {
            "id": "D5C4C1D2-6C0C-4B1F-9A2E-000000000001",
            "name": "Old Coffee",
            "type": "Personal",
            "amount": 12
        }
        """

        let data = Data(json.utf8)
        let beforeDecoding = Date()
        let decoded = try JSONDecoder().decode(
            ExpenseItem.self,
            from: data
        )
        let afterDecoding = Date()

        #expect(decoded.currencyCode == "USD")
        #expect(decoded.amount == 12)
        #expect(decoded.name == "Old Coffee")
        #expect(decoded.type == "Personal")
        #expect(
            decoded.id.uuidString ==
            "D5C4C1D2-6C0C-4B1F-9A2E-000000000001"
        )
        #expect(decoded.date >= beforeDecoding)
        #expect(decoded.date <= afterDecoding)
    }

    @Test func savedExpenseCanBeReloadedAndDeleted() throws {
        let suitName = "iExpenseTest-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suitName))
        defer { defaults.removePersistentDomain(forName: suitName) }

        let expenses = Expenses(defaults: defaults)
        let item = ExpenseItem(name: "Chicken", type: "Personal", amount: 350.0, currencyCode: "TRY")
        expenses.items.append(item)
        let reloaded = Expenses(defaults: defaults)

        #expect(reloaded.items.count == 1)
        #expect(reloaded.items.first?.id == item.id)

        reloaded.items.removeAll()
        let afterDeletion = Expenses(defaults: defaults)

        #expect(afterDeletion.items.isEmpty)

    }

    @Test func unreadableDataIsNotOverwritten() throws {

        let suitName = "iExpenseTest-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suitName))
        defer { defaults.removePersistentDomain(forName: suitName) }

        let originalData = Data("not JSON".utf8)
        defaults.set(originalData, forKey: "Project7Items")

        let expenses = Expenses(defaults: defaults)

        #expect(expenses.loadErrorMessage != nil)

        let item = ExpenseItem(name: "Chicken", type: "Personal", amount: 350.0, currencyCode: "TRY")
        expenses.items.append(item)
        let storedData = defaults.data(forKey: "Project7Items")

        #expect(storedData == originalData)

    }
}
