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

    var displayName: String { rawValue.capitalized }
}

struct HabitIcon: Identifiable {
    let symbol: String
    let label: String
    var id: String { symbol }
}

enum HabitIcons {
    static let defaultSymbol = "drop.fill"

    static let all: [HabitIcon] = [
        HabitIcon(symbol: "drop.fill", label: "Water"),
        HabitIcon(symbol: "book.fill", label: "Reading"),
        HabitIcon(symbol: "figure.walk", label: "Walking"),
        HabitIcon(symbol: "figure.run", label: "Running"),
        HabitIcon(symbol: "dumbbell.fill", label: "Workout"),
        HabitIcon(symbol: "figure.mind.and.body", label: "Yoga"),
        HabitIcon(symbol: "bed.double.fill", label: "Sleep"),
        HabitIcon(symbol: "leaf.fill", label: "Nature"),
        HabitIcon(symbol: "carrot.fill", label: "Healthy eating"),
        HabitIcon(symbol: "cup.and.saucer.fill", label: "Coffee or tea"),
        HabitIcon(symbol: "pills.fill", label: "Medication"),
        HabitIcon(symbol: "pencil", label: "Writing"),
        HabitIcon(symbol: "music.note", label: "Music"),
        HabitIcon(symbol: "brain.head.profile", label: "Learning"),
        HabitIcon(symbol: "dollarsign.circle.fill", label: "Saving money"),
        HabitIcon(symbol: "heart.fill", label: "Self-care"),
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
