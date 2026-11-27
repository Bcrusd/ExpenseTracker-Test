import Foundation

enum MoneyInput {
    static func amount(from text: String, locale: Locale) -> Double? {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let separator = locale.decimalSeparator ?? "."
        let parts = input.components(separatedBy: separator)
        guard (1...2).contains(parts.count), !parts[0].isEmpty, parts[0].count <= 12,
              parts.count == 1 || (1...2).contains(parts[1].count) else { return nil }

        let normalized = parts.compactMap { part -> String? in
            var digits = ""
            for character in part {
                guard character.unicodeScalars.count == 1,
                      character.unicodeScalars.allSatisfy(CharacterSet.decimalDigits.contains),
                      let value = character.wholeNumberValue else { return nil }
                digits += String(value)
            }
            return digits
        }
        guard normalized.count == parts.count,
              let value = Double(normalized.joined(separator: ".")), value > 0 else { return nil }
        return value
    }

    static func formatted(_ amount: Double, locale: Locale) -> String {
        amount.formatted(.number.locale(locale).grouping(.never).precision(.fractionLength(0...2)))
    }
}
