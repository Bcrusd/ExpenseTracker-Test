import Foundation

enum ExpenseCSV {
    static func encode(_ expenses: [ExpenseItem]) -> Data {
        let dateFormatter = ISO8601DateFormatter()
        let header = "name,category,amount,currency,date"
        let rows = expenses.map { item in
            [cell(item.name), cell(item.type), String(item.amount), cell(item.currencyCode),
             cell(dateFormatter.string(from: item.date))].joined(separator: ",")
        }
        return Data(([header] + rows).joined(separator: "\r\n").appending("\r\n").utf8)
    }

    static func cell(_ value: String) -> String {
        // Spreadsheet programs may interpret user-entered names as formulas.
        let firstNonWhitespace = value.first { !$0.isWhitespace }
        let needsEscape = firstNonWhitespace.map { "=+-@＝＋－＠".contains($0) } == true
            || value.first.map { $0 == "\t" || $0 == "\r" || $0 == "\n" } == true
        let safe = (needsEscape ? "'" : "") + value
        return "\"" + safe.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }
}
