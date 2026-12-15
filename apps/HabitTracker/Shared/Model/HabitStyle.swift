import SwiftUI

enum HabitColor: String, CaseIterable, Identifiable {
    case blue, green, orange, red, pink, purple, indigo, teal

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
        }
    }
}

struct HabitIcon: Identifiable {
    let symbol: String
    let label: String
    var id: String { symbol }
}

enum HabitIcons {
    static let defaultSymbol = "drop.fill"

    static let all: [HabitIcon] = [
        HabitIcon(symbol: "drop.fill", label: String(localized: "Water")),
        HabitIcon(symbol: "book.fill", label: String(localized: "Reading")),
        HabitIcon(symbol: "figure.walk", label: String(localized: "Walking")),
        HabitIcon(symbol: "figure.run", label: String(localized: "Running")),
        HabitIcon(symbol: "dumbbell.fill", label: String(localized: "Workout")),
        HabitIcon(symbol: "figure.mind.and.body", label: String(localized: "Yoga")),
        HabitIcon(symbol: "bed.double.fill", label: String(localized: "Sleep")),
        HabitIcon(symbol: "leaf.fill", label: String(localized: "Nature")),
        HabitIcon(symbol: "carrot.fill", label: String(localized: "Healthy eating")),
        HabitIcon(symbol: "cup.and.saucer.fill", label: String(localized: "Coffee or tea")),
        HabitIcon(symbol: "pills.fill", label: String(localized: "Medication")),
        HabitIcon(symbol: "pencil", label: String(localized: "Writing")),
        HabitIcon(symbol: "music.note", label: String(localized: "Music")),
        HabitIcon(symbol: "brain.head.profile", label: String(localized: "Learning")),
        HabitIcon(symbol: "dollarsign.circle.fill", label: String(localized: "Saving money")),
        HabitIcon(symbol: "heart.fill", label: String(localized: "Self-care")),
    ]

    static func isKnown(_ symbol: String) -> Bool {
        all.contains { $0.symbol == symbol }
    }
}

extension Habit {
    var tint: Color {
        (HabitColor(rawValue: colorName) ?? .blue).color
    }

    var symbol: String {
        HabitIcons.isKnown(iconName) ? iconName : HabitIcons.defaultSymbol
    }
}
