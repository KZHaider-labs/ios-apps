import SwiftUI

/// The shared 10-color palette (no yellow or mint: white glyphs are unreadable on them).
enum AppColor: String, CaseIterable, Identifiable {
    case blue, green, orange, red, pink, purple, indigo, teal, gray, brown

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .blue: return .blue
        case .green: return .green
        case .orange: return .orange
        case .red: return .red
        case .pink: return .pink
        case .purple: return .purple
        case .indigo: return .indigo
        case .teal: return .teal
        case .gray: return .gray
        case .brown: return .brown
        }
    }

    /// Translated name, read out by VoiceOver.
    var displayName: String {
        switch self {
        case .blue: return String(localized: "Blue")
        case .green: return String(localized: "Green")
        case .orange: return String(localized: "Orange")
        case .red: return String(localized: "Red")
        case .pink: return String(localized: "Pink")
        case .purple: return String(localized: "Purple")
        case .indigo: return String(localized: "Indigo")
        case .teal: return String(localized: "Teal")
        case .gray: return String(localized: "Gray")
        case .brown: return String(localized: "Brown")
        }
    }
}

struct AppIcon: Identifiable {
    let symbol: String
    let label: String
    var id: String { symbol }
}

/// Replace with icons that fit the app (SF Symbols available on iOS 17 / macOS 14),
/// and add their labels to l10n/strings.py. Multiples of 6 fill the picker grid evenly.
enum AppIcons {
    static let defaultSymbol = "star.fill"

    static let all: [AppIcon] = [
        AppIcon(symbol: "star.fill", label: String(localized: "Star")),
        AppIcon(symbol: "heart.fill", label: String(localized: "Heart")),
        AppIcon(symbol: "bookmark.fill", label: String(localized: "Bookmark")),
        AppIcon(symbol: "flag.fill", label: String(localized: "Flag")),
        AppIcon(symbol: "bolt.fill", label: String(localized: "Lightning")),
        AppIcon(symbol: "leaf.fill", label: String(localized: "Leaf")),
        AppIcon(symbol: "flame.fill", label: String(localized: "Flame")),
        AppIcon(symbol: "moon.fill", label: String(localized: "Moon")),
        AppIcon(symbol: "sun.max.fill", label: String(localized: "Sun")),
        AppIcon(symbol: "gift.fill", label: String(localized: "Gift")),
        AppIcon(symbol: "house.fill", label: String(localized: "Home")),
        AppIcon(symbol: "briefcase.fill", label: String(localized: "Work")),
    ]

    static func isKnown(_ symbol: String) -> Bool {
        all.contains { $0.symbol == symbol }
    }
}

extension Item {
    var tint: Color {
        (AppColor(rawValue: colorName) ?? .blue).color
    }

    var symbol: String {
        AppIcons.isKnown(iconName) ? iconName : AppIcons.defaultSymbol
    }
}
