import SwiftUI
import UniformTypeIdentifiers

struct WelcomeView: View {
    let onContinue: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                Image(systemName: "chart.bar.xaxis")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                    .frame(width: 64, height: 64)
                    .background(Color(red: 0.06, green: 0.35, blue: 0.31), in: RoundedRectangle(cornerRadius: 19))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Welcome to iExpense")
                        .font(.largeTitle.bold())
                        .accessibilityAddTraits(.isHeader)
                    Text("A clearer view of what you spend.")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                feature("See where your money went",
                        detail: "Review spending by month and currency.",
                        symbol: "calendar")
                feature("Make sense of receipts",
                        detail: "Read a photo on device and confirm the amount yourself.",
                        symbol: "text.viewfinder")
                feature("Keep your records with you",
                        detail: "No account required. Export your records anytime.",
                        symbol: "lock")
            }
            .frame(maxWidth: 440)
            .padding(28)
            .frame(maxWidth: .infinity)
        }
        .defaultScrollAnchor(.center, for: .alignment)
        .safeAreaInset(edge: .bottom) {
            Button(action: onContinue) {
                Text("Get Started").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .frame(maxWidth: 440)
            .padding(.horizontal, 28)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(.bar)
        }
    }

    private func feature(_ headline: LocalizedStringKey, detail: LocalizedStringKey, symbol: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: symbol)
                .font(.title3.weight(.semibold))
                .foregroundStyle(Color.accentColor)
                .frame(width: 30)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(headline).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

struct SettingsView: View {
    @Environment(AppServices.self) private var services: AppServices?
    @AppStorage("analyticsOptIn") private var analyticsOptIn = false
    @AppStorage("diagnosticsOptIn") private var diagnosticsOptIn = false
    @AppStorage("monthlyBudgetAmount") private var budgetAmount = 0.0
    @AppStorage("monthlyBudgetCurrency") private var budgetCurrency = "USD"
    let expenses: Expenses

    @State private var showingExporter = false
    @State private var exportDocument: ExpenseExport?
    @State private var exportType: UTType = .json
    @State private var showingPro = false
    @State private var showingExportError = false
    @State private var showingWelcome = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Spending") {
                    NavigationLink {
                        BudgetSettingsView(amount: budgetAmount, currency: budgetCurrency) { amount, currency in
                            budgetAmount = amount
                            budgetCurrency = currency
                        }
                    } label: {
                        LabeledContent {
                            if budgetAmount > 0 {
                                Text(budgetAmount, format: .currency(code: budgetCurrency))
                            } else {
                                Text("Off")
                            }
                        } label: {
                            Label("Monthly Budget", systemImage: "gauge.with.dots.needle.50percent")
                        }
                    }
                }

                Section {
                    Button("Export JSON", systemImage: "square.and.arrow.up") { exportExpenses(asCSV: false) }
                        .disabled(expenses.items.isEmpty || expenses.loadErrorMessage != nil)

                    if let services, services.proConfigured {
                        if services.hasPro {
                            Button("Export CSV", systemImage: "tablecells") { exportExpenses(asCSV: true) }
                                .disabled(expenses.items.isEmpty || expenses.loadErrorMessage != nil)
                        } else {
                            Button("Get iExpense Pro", systemImage: "sparkles") { showingPro = true }
                        }
                    }
                } header: {
                    Text("Your data")
                } footer: {
                    Text("Exports include all months and contain your expense details.")
                }

                if let services, services.analyticsConfigured || services.diagnosticsConfigured {
                    Section {
                        if services.analyticsConfigured {
                            Toggle("Share Usage Analytics", isOn: $analyticsOptIn)
                        }
                        if services.diagnosticsConfigured {
                            Toggle("Share Crash Reports", isOn: $diagnosticsOptIn)
                        }
                    } header: {
                        Text("Improve iExpense")
                    } footer: {
                        Text("Optional. Expense details and receipt photos are never included. Changes to crash reporting apply fully after reopening the app.")
                    }
                }

                Section("About") {
                    NavigationLink("Privacy") { PrivacyView() }
                    if let support = services?.configuration.link("SupportURL") {
                        Link("Support", destination: support)
                    }
                    Button("Show Welcome Guide", systemImage: "info.circle") {
                        showingWelcome = true
                    }
                    LabeledContent("Version", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingWelcome) {
                WelcomeView { showingWelcome = false }
            }
            .sheet(isPresented: $showingPro) {
                if let services { ProView(services: services) }
            }
            .fileExporter(isPresented: $showingExporter, document: exportDocument, contentType: exportType, defaultFilename: "iExpense-Expenses") { result in
                if case .failure = result { showingExportError = true }
            }
            .alert("Export failed", isPresented: $showingExportError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your expenses were not changed. Try exporting again.")
            }
        }
    }

    private func exportExpenses(asCSV: Bool) {
        do {
            if asCSV {
                guard services?.hasPro == true else { return }
                exportType = .commaSeparatedText
                exportDocument = ExpenseExport(data: ExpenseCSV.encode(expenses.items))
            } else {
                let encoder = JSONEncoder()
                encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
                encoder.dateEncodingStrategy = .iso8601
                exportType = .json
                exportDocument = ExpenseExport(data: try encoder.encode(expenses.items))
            }
            showingExporter = true
        } catch {
            showingExportError = true
        }
    }
}

private struct BudgetSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale
    @State private var draftAmount: String?
    @State private var currency: String
    let amount: Double
    let onSave: (Double, String) -> Void

    init(amount: Double, currency: String, onSave: @escaping (Double, String) -> Void) {
        self.amount = amount
        _currency = State(initialValue: currency)
        self.onSave = onSave
    }

    private var input: String {
        draftAmount ?? (amount > 0 ? MoneyInput.formatted(amount, locale: locale) : "")
    }

    var body: some View {
        let value = MoneyInput.amount(from: input, locale: locale)
        Form {
            Section {
                TextField("Monthly amount", text: Binding(get: { input }, set: { draftAmount = $0 }))
                    .keyboardType(.decimalPad)
                Picker("Currency", selection: $currency) {
                    ForEach(["USD", "TRY", "EUR"], id: \.self) { Text($0) }
                }
            } footer: {
                Text("The budget applies to the current month and counts only expenses in the selected currency.")
            }

            if amount > 0 {
                Button("Turn Off Budget", role: .destructive) {
                    onSave(0, currency)
                    dismiss()
                }
            }
        }
        .navigationTitle("Monthly Budget")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    guard let value else { return }
                    onSave(value, currency)
                    dismiss()
                }
                .disabled(value == nil)
            }
        }
    }
}

private struct PrivacyView: View {
    @Environment(AppServices.self) private var services: AppServices?

    var body: some View {
        Form {
            Section("Local storage") {
                Text("iExpense stores your expense records, budget, and welcome preference on your device. It does not require an account or send expense data to the developer.")
            }
            Section("Receipt photos") {
                Text("You can select a photo to recognize its text on your device. The app does not keep the photo or the recognized text after you close the form.")
            }
            if let services, services.proConfigured || services.analyticsConfigured || services.diagnosticsConfigured {
                Section("Optional services") {
                    if services.proConfigured {
                        Text("Adapty handles purchase status and restoration for iExpense Pro.")
                    }
                    if services.analyticsConfigured || services.diagnosticsConfigured {
                        Text("If you opt in, Amplitude receives basic usage events and Firebase Crashlytics receives crash diagnostics. Expense details and receipt contents are not sent.")
                    }
                }
            }
            if let privacyURL = services?.configuration.link("PrivacyURL") {
                Link("Full Privacy Policy", destination: privacyURL)
            }
            Section("Exports and deletion") {
                Text("If you export your expenses, you choose where to save the file and whom to share it with. You can delete individual records from the expense list.")
            }
        }
        .navigationTitle("Privacy")
    }
}

private struct ExpenseExport: FileDocument {
    static let readableContentTypes: [UTType] = [.json, .commaSeparatedText]
    let data: Data

    init(data: Data) {
        self.data = data
    }

    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.data = data
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}
