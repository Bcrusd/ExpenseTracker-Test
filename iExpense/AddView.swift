//
//  AddView.swift
//  iExpense
//
//  Created by Bora Kulak on 11/10/2026.
//

import SwiftUI
import PhotosUI

struct AddView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale
    @Environment(AppServices.self) private var services: AppServices?

    @State private var name = ""
    @State private var type = "Personal"
    @State private var draftAmount: String?
    @State private var currencyCode = "USD"
    @State private var date = Date()
    @State private var showingMissingExpenseAlert = false
    @State private var receiptPhoto: PhotosPickerItem?
    @State private var receiptLines: [String] = []
    @State private var isReadingReceipt = false
    @State private var receiptMessage: String?

    var expenses: Expenses

    let expense: ExpenseItem?
    let onSave: (Date) -> Void

    private var types: [String] {
        let options = ["Business", "Personal"]
        if let category = expense?.type, !options.contains(category) { return options + [category] }
        return options
    }
    private var amountInput: String {
        draftAmount ?? expense.map { MoneyInput.formatted($0.amount, locale: locale) } ?? ""
    }
    private var amount: Double? {
        // Editing another field must not round an existing value in storage.
        if draftAmount == nil, let expense {
            return expense.amount > 0 && expense.amount.isFinite ? expense.amount : nil
        }
        return MoneyInput.amount(from: amountInput, locale: locale)
    }
    private var currencies: [String] {
        let supported = ["USD", "TRY", "EUR"]
        guard let existing = expense?.currencyCode, !supported.contains(existing) else { return supported }
        return supported + [existing]
    }

    var isNameValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var isAmountValid: Bool {
        amount != nil
    }

    var isFormValid: Bool {
        isNameValid && isAmountValid
    }

    init(
        expenses: Expenses,
        expense: ExpenseItem? = nil,
        initialDate: Date? = nil,
        onSave: @escaping (Date) -> Void = { _ in }
    ) {

        self.expenses = expenses
        self.expense = expense
        self.onSave = onSave

        _name = State(initialValue: expense?.name ?? "")
        _type = State(initialValue: expense?.type ?? "Personal")
        _currencyCode = State(initialValue: expense?.currencyCode ?? "USD")
        _date = State(initialValue: expense?.date ?? initialDate ?? Date())
    }

    var formTitle: String {
        if expense == nil {
            return "Add New Expense"
        } else {
            return "Edit Expense"
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Expense details") {
                    TextField("Name", text: $name)
                        .accessibilityIdentifier("expenseName")

                    if !name.isEmpty, !isNameValid {
                        Text("Enter an expense name.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    Picker("Type", selection: $type) {
                        ForEach(types, id: \.self) {
                            Text($0)
                        }
                    }

                    Picker("Currency", selection: $currencyCode) {
                        ForEach(currencies, id: \.self) { code in
                            Text(code)
                        }
                    }

                    DatePicker(
                        "Date",
                        selection: $date,
                        in: ...Date(),
                        displayedComponents: .date
                    )

                    TextField("Amount", text: Binding(get: { amountInput }, set: { draftAmount = $0 }))
                        .keyboardType(.decimalPad)
                        .accessibilityIdentifier("expenseAmount")

                    if !amountInput.isEmpty, !isAmountValid {
                        Text("Enter a positive amount with up to two decimal places.")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }

                Section {
                    PhotosPicker(selection: $receiptPhoto, matching: .images) {
                        Label("Read Receipt Photo", systemImage: "text.viewfinder")
                    }
                    if isReadingReceipt {
                        ProgressView("Reading receipt…")
                    }
                    if let receiptMessage {
                        Text(receiptMessage)
                            .foregroundStyle(.secondary)
                    }
                    if let suggestedAmount = ReceiptTotal.suggestion(in: receiptLines) {
                        Button {
                            draftAmount = MoneyInput.formatted(suggestedAmount, locale: locale)
                        } label: {
                            LabeledContent("Use suggested amount") {
                                Text(suggestedAmount, format: .number)
                            }
                        }
                    }
                    if !receiptLines.isEmpty {
                        DisclosureGroup("Recognized Text") {
                            Text(receiptLines.joined(separator: "\n"))
                                .font(.footnote)
                                .textSelection(.enabled)
                        }
                    }
                } header: {
                    Text("Receipt")
                } footer: {
                    Text("Text is recognized on device. Check the amount and currency before saving. The app does not save the photo.")
                }
            }
            .navigationTitle(formTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(!isFormValid || expenses.loadErrorMessage != nil)
                }
            }
        }
        .task(id: receiptPhoto) {
            await readReceipt(receiptPhoto)
        }
        .alert("Expense not found", isPresented: $showingMissingExpenseAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This expense is no longer in the list. Close the form and check your expenses.")
        }
    }

    private func readReceipt(_ photo: PhotosPickerItem?) async {
        receiptLines = []
        receiptMessage = nil
        isReadingReceipt = photo != nil
        guard let photo else { return }
        defer {
            if !Task.isCancelled { isReadingReceipt = false }
        }

        do {
            guard let data = try await photo.loadTransferable(type: Data.self) else {
                if !Task.isCancelled { receiptMessage = "Could not open this photo. Choose another one." }
                return
            }
            try Task.checkCancellation()
            let lines = try await ReceiptReader.read(data)
            try Task.checkCancellation()
            receiptLines = lines
            if !lines.isEmpty { services?.track(.receiptRead) }
            if lines.isEmpty {
                receiptMessage = "No readable text found. Try a clearer photo."
            }
        } catch {
            if !Task.isCancelled {
                services?.reportReceiptReadFailure()
                receiptMessage = "Could not read this receipt. Try another photo or enter the amount manually."
            }
        }
    }

    private func save() {
        guard isNameValid, let amount, expenses.loadErrorMessage == nil else { return }

        let item = ExpenseItem(
            id: expense?.id ?? UUID(),
            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
            type: type,
            amount: amount,
            currencyCode: currencyCode,
            date: date
        )

        if let existingExpense = expense {
            guard let index = expenses.items.firstIndex(where: { candidate in
                candidate.id == existingExpense.id
            }) else {
                showingMissingExpenseAlert = true
                return
            }

            expenses.items[index] = item
            services?.track(.expenseEdited)
        } else {
            expenses.items.append(item)
            services?.track(.expenseCreated)
        }
        onSave(item.date)
        dismiss()
    }
}

#Preview {
    AddView(expenses: Expenses())
}
