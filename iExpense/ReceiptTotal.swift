import Foundation

enum ReceiptTotal {
    static func suggestion(in lines: [String]) -> Double? {
        // Match labeled totals only. If different totals are present, leave the choice to the user.
        let pattern = #"(?i)^\s*(?:grand\s+total|amount\s+due|genel\s+toplam|toplam|total)\s*[:=]?\s*(?:TRY|USD|EUR|TL|[₺$€*])?\s*([0-9]+(?:[.,][0-9]{3})*[.,][0-9]{2}|[0-9]+)\s*(?:TRY|USD|EUR|TL|[₺$€])?\s*$"#
        guard let expression = try? NSRegularExpression(pattern: pattern) else { return nil }

        let matches = Set(lines.compactMap { line -> Double? in
            guard let match = expression.firstMatch(in: line, range: NSRange(line.startIndex..., in: line)),
                  let range = Range(match.range(at: 1), in: line) else { return nil }
            let token = line[range]
            let normalized: String
            if let separator = token.lastIndex(where: { $0 == "." || $0 == "," }) {
                let whole = token[..<separator].filter(\.isNumber)
                normalized = whole + "." + token[token.index(after: separator)...]
            } else {
                normalized = String(token)
            }
            guard let value = Double(normalized), value.isFinite, value > 0 else { return nil }
            return value
        })
        return matches.count == 1 ? matches.first : nil
    }
}
