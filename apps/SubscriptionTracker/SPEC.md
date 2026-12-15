# Subscription Tracker: Spec v1

Working name: **SubscriptionTracker**. Home-screen name for now: **Renewals** (short enough not to be cut off). The store name gets decided before release.

## Purpose
Show people what they pay for every week, month and year, and what renews next, so they cancel what they don't use **before** being charged again. The main promise: *"This app saved me money."*

## Who it's for
Anyone in any country who pays for streaming, music, apps, cloud storage, phone or internet plans, gyms, news, software and so on. It works in any currency and has no account, no internet and no bank connection. Data stays on the device.

## v1 features
1. **Upcoming list**: active subscriptions sorted by next renewal date. Each row shows the icon in its color, the name, the price with its cycle ("$9.99 / month" or "Rs 1,500 / year" in local format), and when it renews ("Today", "Tomorrow", "In 3 days", or a date). Anything renewing within 7 days is highlighted.
2. **Totals header**: the cost per month and per year across active subscriptions, **grouped by currency** (e.g. "PKR 3,200 / mo · USD 24.98 / mo"). No exchange rates in v1, since they'd need the internet.
3. **Add / edit**:
   - name (required)
   - price (required, > 0)
   - currency (defaults to the device region's currency, searchable list of world currencies)
   - billing cycle: every N weeks / months / years, with N from 1 to 12 ("monthly" = every 1 month)
   - first payment date
   - icon and color (same curated approach as HabitTracker)
   - optional **free trial**: a trial end date. While the trial is running, the next "renewal" is the first paid charge, labelled "Trial ends".
4. **Detail**:
   - next renewal date
   - monthly and yearly equivalent cost
   - total paid so far (charges since the first payment date, up to today)
   - the last few and next few charge dates
5. **Cancel / resume**: marking a subscription cancelled moves it to a "Cancelled" section and takes it out of the totals. The header shows **"Saving X / month"** from cancelled subscriptions. Delete is separate and asks for confirmation.
6. **Empty state** with an "Add your first subscription" button.

## Date rules (must be unit-tested)
- Charge dates are always computed from the **first payment date** (start + k × cycle), never by adding to the previous charge. That way a subscription that starts on Jan 31 charges on Feb 28/29 and then Mar 31, without drifting.
- "Renews today" counts as upcoming, not past.
- Monthly equivalent: weekly × 52 / 12, yearly / 12, every-N cycles scaled the same way.
- These rules must work across time zones, daylight saving, leap years and the user's calendar settings.

## Not in v1 (later / Pro)
Renewal reminders (notifications), widgets, iCloud sync, currency conversion, charts and categories, CSV export, shared/family cost split.

## Global
- 10 languages like HabitTracker (en, es, pt-BR, fr, de, ja, ko, ar, tr, id), right-to-left support, plurals.
- Every amount is formatted with the subscription's own currency code in the user's locale (digits, separators, symbol position).

## Platforms
iPhone (iOS 17+) and Mac (macOS 14+), one shared SwiftUI codebase, SwiftData, same project and CI setup as HabitTracker.

## Definition of done
- CI builds both targets, all unit tests pass, and all 10 languages are inside the app.
- On Appetize: add, edit, cancel, resume and delete subscriptions in different currencies and cycles; totals and "renews in" text are correct; it works in Arabic, in dark mode and at XXXL text size.
