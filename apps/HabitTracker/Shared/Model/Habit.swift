import Foundation
import SwiftData

@Model
final class Habit {
    var name: String = ""
    var iconName: String = "drop.fill"
    var colorName: String = "blue"
    var sortOrder: Int = 0
    var createdAt: Date = Date()
    /// Day keys ("yyyy-MM-dd") of the days this habit was done. Only change it through `toggle(on:)`.
    var completedDays: [String] = []

    init(name: String, iconName: String, colorName: String, sortOrder: Int) {
        self.name = name
        self.iconName = iconName
        self.colorName = colorName
        self.sortOrder = sortOrder
        self.createdAt = Date()
        self.completedDays = []
    }

    var completedSet: Set<String> {
        Set(completedDays)
    }

    var totalCompletions: Int {
        completedSet.count
    }

    func isDone(on date: Date, calendar: Calendar = .current) -> Bool {
        completedDays.contains(DayKey.key(for: date, calendar: calendar))
    }

    func toggle(on date: Date, calendar: Calendar = .current) {
        completedDays = DayKey.toggled(completedDays, key: DayKey.key(for: date, calendar: calendar))
    }

    func currentStreak(today: Date, calendar: Calendar = .current) -> Int {
        StreakCalculator.currentStreak(completedDays: completedSet, today: today, calendar: calendar)
    }

    func bestStreak(calendar: Calendar = .current) -> Int {
        StreakCalculator.bestStreak(completedDays: completedSet, calendar: calendar)
    }
}
