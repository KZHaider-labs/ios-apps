import Foundation

struct CurrencyInfo: Identifiable, Equatable {
    let code: String
    let name: String

    var id: String { code }
}

enum CurrencyCatalog {
    /// Current world currencies with names in `nameLocale`, sorted by name.
    static func all(nameLocale: Locale) -> [CurrencyInfo] {
        var seen = Set<String>()
        var result: [CurrencyInfo] = []
        for code in Locale.commonISOCurrencyCodes where seen.insert(code).inserted {
            result.append(CurrencyInfo(code: code, name: name(for: code, locale: nameLocale)))
        }
        return result.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    static func name(for code: String, locale: Locale) -> String {
        locale.localizedString(forCurrencyCode: code) ?? code
    }

    /// Matches a code prefix ("jp" → JPY) or any part of the name ("dollar").
    static func filter(_ list: [CurrencyInfo], query: String) -> [CurrencyInfo] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return list }
        let lowered = trimmed.lowercased()
        return list.filter { info in
            info.code.lowercased().hasPrefix(lowered) || info.name.localizedStandardContains(trimmed)
        }
    }

    static func deviceCurrencyCode(_ locale: Locale) -> String {
        locale.currency?.identifier ?? "USD"
    }
}
