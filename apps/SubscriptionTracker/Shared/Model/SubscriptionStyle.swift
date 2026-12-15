import SwiftUI

enum SubColor: String, CaseIterable, Identifiable {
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

struct SubIcon: Identifiable {
    let symbol: String
    let label: String
    var id: String { symbol }
}

enum SubIcons {
    static let defaultSymbol = "creditcard.fill"

    static let all: [SubIcon] = [
        SubIcon(symbol: "tv.fill", label: String(localized: "TV and streaming")),
        SubIcon(symbol: "play.rectangle.fill", label: String(localized: "Video")),
        SubIcon(symbol: "music.note", label: String(localized: "Music")),
        SubIcon(symbol: "headphones", label: String(localized: "Podcasts and audiobooks")),
        SubIcon(symbol: "book.fill", label: String(localized: "Books")),
        SubIcon(symbol: "newspaper.fill", label: String(localized: "News")),
        SubIcon(symbol: "gamecontroller.fill", label: String(localized: "Games")),
        SubIcon(symbol: "icloud.fill", label: String(localized: "Cloud storage")),
        SubIcon(symbol: "laptopcomputer", label: String(localized: "Software")),
        SubIcon(symbol: "sparkles", label: String(localized: "AI tools")),
        SubIcon(symbol: "lock.shield.fill", label: String(localized: "VPN and security")),
        SubIcon(symbol: "antenna.radiowaves.left.and.right", label: String(localized: "Phone plan")),
        SubIcon(symbol: "wifi", label: String(localized: "Internet")),
        SubIcon(symbol: "bolt.fill", label: String(localized: "Utilities")),
        SubIcon(symbol: "house.fill", label: String(localized: "Home and rent")),
        SubIcon(symbol: "umbrella.fill", label: String(localized: "Insurance")),
        SubIcon(symbol: "dumbbell.fill", label: String(localized: "Gym and fitness")),
        SubIcon(symbol: "heart.fill", label: String(localized: "Health")),
        SubIcon(symbol: "graduationcap.fill", label: String(localized: "Education")),
        SubIcon(symbol: "takeoutbag.and.cup.and.straw.fill", label: String(localized: "Food delivery")),
        SubIcon(symbol: "cart.fill", label: String(localized: "Shopping")),
        SubIcon(symbol: "tram.fill", label: String(localized: "Transport")),
        SubIcon(symbol: "pawprint.fill", label: String(localized: "Pets")),
        SubIcon(symbol: "creditcard.fill", label: String(localized: "Other")),
    ]

    static func isKnown(_ symbol: String) -> Bool {
        all.contains { $0.symbol == symbol }
    }
}

extension SubscriptionItem {
    var tint: Color {
        (SubColor(rawValue: colorName) ?? .blue).color
    }

    var symbol: String {
        SubIcons.isKnown(iconName) ? iconName : SubIcons.defaultSymbol
    }
}
