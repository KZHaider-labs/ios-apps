# Habit Tracker: Spec v1

Working name: **HabitTracker**. The store name will be decided before release (the release-advisor checks availability).

## Purpose
Help someone build daily habits: tick each habit off once a day and stay motivated by seeing streaks.

## Who it's for
Anyone who wants a simple, private habit tracker. No account, no internet, no ads, and data stays on the device.

## v1 features
1. **Today list**: all habits, each with its icon, name, current streak and a big check button to mark it done (or undo) for today.
2. **Add / edit habit**: name (required), SF Symbol icon from a small curated set, and a color from a small palette. Delete with confirmation.
3. **Habit detail**: the last 5 weeks as a calendar grid (done days filled), current streak, best streak, total completions. Past days within the grid can be toggled, to fix forgotten check-offs.
4. **Streak rules**: a habit is daily. The current streak counts consecutive done days ending today, or ending yesterday if today isn't done yet. The best streak is the longest run ever.
5. **Empty state**: a friendly message and an "Add your first habit" button.
6. **Reorder** habits by drag on iPhone and Mac.

## Not in v1 (later)
Reminders/notifications, weekly or custom schedules, widgets, iCloud sync, charts, themes, export.

## Platforms
- iPhone (iOS 17+): Today list → push to detail, add/edit in a sheet.
- Mac (macOS 14+): sidebar list of habits plus a detail pane, add/edit in a sheet, resizable window.
- One shared SwiftUI codebase, SwiftData for storage.

## Definition of done
- CI builds both the iPhone and Mac targets without errors.
- On Appetize: add, check off, uncheck, edit, reorder and delete habits. Data is still there after the app restarts.
- Streak numbers are correct (covered by unit tests of the streak logic in CI).
- Looks right in light and dark mode and with large text.
