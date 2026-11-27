# iExpense

A native iOS expense tracker built with SwiftUI. Track daily spending, review monthly trends, set a budget, and read receipt totals on device without creating an account.

![iExpense onboarding, monthly spending, and dark mode](docs/demo/ekran-turu.png)

*Simulator screenshots use fictional expense records.*

**SwiftUI · Swift Charts · Vision · Swift Testing · Adapty · Amplitude · Firebase Crashlytics**

## Features

- Create, edit, and delete expenses with a date, category, and currency.
- Browse and search monthly history, see a daily spending chart and per-currency totals, and set a monthly budget. Totals do not convert currencies.
- Read a receipt photo on device. Review the recognized text and apply a suggested total if a clear one is found.
- Export all expense records as JSON from Settings. Configured iExpense Pro adds CSV export.
- Keep expenses locally, with write protection if saved records cannot be read.
- Native onboarding, Settings, light and dark appearance, and layouts that adapt to larger text.

## Engineering highlights

| Area | Implementation |
| --- | --- |
| State and persistence | Observation, Codable, and an injectable UserDefaults store; unreadable saved data is protected from automatic overwrites. |
| Money input | Locale-aware validation, including Turkish decimal separators and Arabic digits; totals are calculated separately for each currency. |
| Monthly history | Calendar-based filtering includes the year; deletion uses record identities after filtering and sorting. |
| Receipt recognition | Vision reads a selected image on device. A total is suggested only when a clearly labeled, unambiguous amount is found; the user confirms it. |
| Export | Free JSON export; CSV escaping handles quotes, separators, and spreadsheet formula prefixes. |
| Optional services | Adapty purchase and restore flows, opt-in Amplitude events, and opt-in Firebase Crashlytics reporting. Service keys are supplied locally. |
| Tests | Nine unit tests cover input validation, currency totals, date filtering, deletion, persistence, legacy decoding, receipt totals, and CSV safety. |

## Project status

This is a portfolio project in development, not an App Store release. The core expense features run without service credentials. Purchase and reporting integrations require vendor configuration and end-to-end validation; physical-device checks, signing, and App Store submission are still pending. See the [release checklist](docs/APP_STORE_TESLIM.md).

## Run locally

1. Open `iExpense.xcodeproj` in Xcode.
2. Select the `iExpense` scheme and a device with iOS/iPadOS 26.5 or later.
3. Run with **⌘R**. A physical device requires a signing team in Signing & Capabilities.
4. Run the `iExpenseTests` unit tests from the Test navigator. Storage tests use separate UserDefaults suites.

Adapty, Amplitude and Firebase Crashlytics are integrated. A clean checkout needs no credentials for the local expense features; the optional purchase and reporting flows need [service configuration](docs/SERVIS_KURULUMU.md). The [release checklist](docs/APP_STORE_TESLIM.md) records device checks and the remaining App Store Connect work.

## Code map

- `SpendingView.swift`: monthly dashboard, chart, search, and expense list.
- `AddView.swift`: expense creation, editing, and receipt import.
- `ContentView.swift`: expense model, local store, and monthly calculations.
- `MoneyInput.swift`, `ReceiptTotal.swift`, `ExpenseCSV.swift`: focused parsing and export helpers.
- `SettingsView.swift`, `ProView.swift`: onboarding, preferences, export, and optional purchase UI.
- `AppServices.swift`: optional SDK configuration, purchases, analytics, and diagnostics.
- `iExpenseTests/`: unit tests using Swift Testing and isolated storage.

## Background and attribution

For the ongoing learning workflow, see the Turkish [30-day GitHub development plan](docs/GUNLUK_GITHUB_PROGRAMI.md) and [work log](docs/CALISMA_GUNLUGU.md). Issue and pull request templates are included in `.github/`.

This project began with Paul Hudson's [Hacking with Swift Project 7](https://github.com/twostraws/HackingWithSwift/tree/main/SwiftUI/project7) and was extended with a monthly dashboard, budgeting, receipt recognition, validation, exports, optional service integrations, and tests. Development included AI assistance. See [Third-party notices](THIRD_PARTY_NOTICES.md) for the original source license.

The Turkish documents in `docs/` record the learning and development process. Older learning notes describe earlier snapshots; the current source code and service setup guide take precedence.
