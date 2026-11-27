import Charts
import SwiftUI

struct ContentView: View {
    @State private var expenses: Expenses

    init(expenses: Expenses = Expenses()) {
        _expenses = State(initialValue: expenses)
    }

    var body: some View {
        TabView {
            Tab("Spending", systemImage: "chart.bar.xaxis") {
                SpendingView(expenses: expenses)
            }
            Tab("Settings", systemImage: "gearshape") {
                SettingsView(expenses: expenses)
            }
        }
    }
}

private struct SpendingView: View {
    @Environment(\.calendar) private var calendar
    @Environment(\.dynamicTypeSize) private var typeSize
    @AppStorage("monthlyBudgetAmount") private var budgetAmount = 0.0
    @AppStorage("monthlyBudgetCurrency") private var budgetCurrency = "USD"
    @State private var month = Date()
    @State private var showingAdd = false
    @State private var selectedExpense: ExpenseItem?
    @State private var preferredCurrency: String?
    @State private var search = ""

    let expenses: Expenses

    private var isCurrentMonth: Bool {
        calendar.isDate(month, equalTo: .now, toGranularity: .month)
    }

    var body: some View {
        let monthlyItems = ExpenseMonth.items(in: month, from: expenses.items, calendar: calendar)
        let totals = ExpenseMonth.totals(for: monthlyItems)
        let query = search.trimmingCharacters(in: .whitespacesAndNewlines)
        let visibleItems = monthlyItems.filter {
            query.isEmpty || $0.name.localizedStandardContains(query)
        }

        NavigationStack {
            List {
                if let message = expenses.loadErrorMessage {
                    ContentUnavailableView("Expenses unavailable",
                                           systemImage: "exclamationmark.triangle",
                                           description: Text(message))
                        .listRowBackground(Color.clear)
                } else {
                    Section {
                        monthControl
                    }
                    Section {
                        summary(for: monthlyItems, totals: totals)
                            .listRowInsets(EdgeInsets())
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                    }
                    if isCurrentMonth, budgetAmount > 0 {
                        Section("Monthly budget") {
                            budgetRow(spent: totals[budgetCurrency, default: 0])
                        }
                    }
                    Section("Expenses") {
                        if visibleItems.isEmpty {
                            emptyState(hasExpenses: !monthlyItems.isEmpty)
                        }
                        ForEach(visibleItems) { item in
                            Button {
                                selectedExpense = item
                            } label: {
                                ExpenseRow(item: item, showStacked: typeSize.isAccessibilitySize)
                            }
                            .buttonStyle(.plain)
                            .swipeActions {
                                Button("Delete", systemImage: "trash", role: .destructive) {
                                    expenses.remove(ids: [item.id])
                                }
                            }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Spending")
            .searchable(text: $search, prompt: "Find an expense in this month")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Expense", systemImage: "plus") { showingAdd = true }
                        .disabled(expenses.loadErrorMessage != nil)
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddView(expenses: expenses, initialDate: initialExpenseDate, onSave: showSavedExpense)
            }
            .sheet(item: $selectedExpense) { expense in
                AddView(expenses: expenses, expense: expense, onSave: showSavedExpense)
            }
        }
    }

    private var initialExpenseDate: Date {
        isCurrentMonth ? .now : (calendar.dateInterval(of: .month, for: month)?.start ?? month)
    }

    private var monthControl: some View {
        HStack(spacing: 8) {
            Button("Previous month", systemImage: "chevron.backward") { moveMonth(by: -1) }
                .labelStyle(.iconOnly)
                .frame(minWidth: 44, minHeight: 44)

            Spacer(minLength: 0)
            VStack(spacing: 2) {
                Text(month, format: .dateTime.month(.wide).year())
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)
                    .accessibilityIdentifier("selectedMonth")
                if !isCurrentMonth {
                    Button("Jump to This Month") { month = .now }
                        .font(.caption.weight(.semibold))
                        .frame(minHeight: 44)
                }
            }
            Spacer(minLength: 0)

            Button("Next month", systemImage: "chevron.forward") { moveMonth(by: 1) }
                .labelStyle(.iconOnly)
                .frame(minWidth: 44, minHeight: 44)
                .disabled(isCurrentMonth)
        }
        .buttonStyle(.borderless)
    }

    private func summary(for items: [ExpenseItem], totals: [String: Decimal]) -> some View {
        let currencies = totals.keys.sorted()
        let currentCurrency = preferredCurrency.flatMap { totals[$0] == nil ? nil : $0 } ?? currencies.first
        return VStack(alignment: .leading, spacing: 16) {
            Label("Monthly spending", systemImage: "chart.bar.xaxis")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.82))

            if let currency = currentCurrency, let total = totals[currency] {
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .firstTextBaseline) {
                        headline(total: total, currency: currency)
                        Spacer(minLength: 12)
                        currencyMenu(currencies, selection: currency)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        headline(total: total, currency: currency)
                        currencyMenu(currencies, selection: currency)
                    }
                }
                if !typeSize.isAccessibilitySize {
                    dailyChart(for: items.filter { $0.currencyCode == currency }, currency: currency)
                }
                Text("\(items.count) expenses this month")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.82))
            } else {
                Text("Nothing spent yet")
                    .font(.title2.bold())
                Text("Your monthly totals appear here.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.82))
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(22)
        .background {
            RoundedRectangle(cornerRadius: 26)
                .fill(LinearGradient(colors: [Color(red: 0.06, green: 0.35, blue: 0.31),
                                              Color(red: 0.04, green: 0.17, blue: 0.16)],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
        }
    }

    private func headline(total: Decimal, currency: String) -> some View {
        Text(total, format: .currency(code: currency))
            .font(.largeTitle.weight(.semibold).monospacedDigit())
            .accessibilityAddTraits(.isHeader)
    }

    @ViewBuilder
    private func currencyMenu(_ currencies: [String], selection: String) -> some View {
        if currencies.count > 1 {
            Menu {
                ForEach(currencies, id: \.self) { code in
                    Button {
                        preferredCurrency = code
                    } label: {
                        if code == selection { Label(code, systemImage: "checkmark") }
                        else { Text(code) }
                    }
                }
            } label: {
                Label(selection, systemImage: "chevron.up.chevron.down")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 10)
                    .frame(minHeight: 44)
                    .background(.white.opacity(0.16), in: Capsule())
            }
            .tint(.white)
            .accessibilityLabel("Summary currency")
            .accessibilityValue(selection)
        } else {
            Text(selection)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.82))
        }
    }

    private func dailyChart(for items: [ExpenseItem], currency: String) -> some View {
        let dailyTotals = Dictionary(grouping: items) { calendar.startOfDay(for: $0.date) }
            .mapValues { $0.reduce(0) { $0 + $1.amount } }
        let interval = calendar.dateInterval(of: .month, for: month) ?? DateInterval(start: month, duration: 86_400)
        return Chart(dailyTotals.keys.sorted(), id: \.self) { day in
            BarMark(x: .value("Date", day, unit: .day),
                    y: .value("Spending", dailyTotals[day, default: 0]))
                .foregroundStyle(Color(red: 0.55, green: 0.91, blue: 0.81))
                .cornerRadius(3)
                .accessibilityLabel(Text(day, format: .dateTime.month().day()))
                .accessibilityValue(Text(dailyTotals[day, default: 0], format: .currency(code: currency)))
        }
        .chartXScale(domain: interval.start...interval.end)
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .frame(height: 68)
        .accessibilityLabel("Spending by day")
    }

    private func budgetRow(spent: Decimal) -> some View {
        let used = NSDecimalNumber(decimal: spent).doubleValue
        return VStack(alignment: .leading, spacing: 8) {
            if used > budgetAmount {
                let overage = (used - budgetAmount).formatted(.currency(code: budgetCurrency))
                Label("\(overage) over budget", systemImage: "exclamationmark.circle")
                    .foregroundStyle(.primary)
            } else {
                let remaining = (budgetAmount - used).formatted(.currency(code: budgetCurrency))
                Text("\(remaining) left")
                    .font(.headline)
            }
            ProgressView(value: min(max(used / budgetAmount, 0), 1))
                .tint(used > budgetAmount ? .orange : .accentColor)
                .accessibilityLabel("Monthly budget used")
            let spentText = spent.formatted(.currency(code: budgetCurrency))
            let budgetText = budgetAmount.formatted(.currency(code: budgetCurrency))
            Text("\(spentText) of \(budgetText) · \(budgetCurrency) only")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 5)
    }

    @ViewBuilder
    private func emptyState(hasExpenses: Bool) -> some View {
        if hasExpenses {
            ContentUnavailableView.search(text: search)
        } else {
            ContentUnavailableView {
                Label("No expenses this month", systemImage: "tray")
            } description: {
                Text("Add your first expense for this month.")
            } actions: {
                Button("Add Expense") { showingAdd = true }
                    .buttonStyle(.bordered)
            }
        }
    }

    private func showSavedExpense(on date: Date) {
        month = date
        search = ""
    }

    private func moveMonth(by offset: Int) {
        guard let start = calendar.dateInterval(of: .month, for: month)?.start,
              let destination = calendar.date(byAdding: .month, value: offset, to: start)
        else { return }
        month = destination
    }
}

private struct ExpenseRow: View {
    let item: ExpenseItem
    let showStacked: Bool

    var body: some View {
        let layout = showStacked ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
                                 : AnyLayout(HStackLayout(alignment: .center, spacing: 12))
        layout {
            HStack(spacing: 12) {
                Image(systemName: item.type == "Business" ? "briefcase.fill" : "bag.fill")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Color.accentColor)
                    .frame(width: 38, height: 38)
                    .background(Color.accentColor.opacity(0.13), in: RoundedRectangle(cornerRadius: 11))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.name)
                        .font(.body.weight(.semibold))
                    Text(item.date, format: .dateTime.month(.abbreviated).day())
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Text(item.type)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            if !showStacked { Spacer(minLength: 2) }
            VStack(alignment: showStacked ? .leading : .trailing, spacing: 2) {
                Text(item.amount, format: .currency(code: item.currencyCode))
                    .font(.subheadline.weight(.semibold).monospacedDigit())
                Text(item.currencyCode)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.secondary)
            }
            if !showStacked {
                Image(systemName: "chevron.forward")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 5)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityHint("Double-tap to edit")
    }
}

#Preview {
    ContentView()
}
