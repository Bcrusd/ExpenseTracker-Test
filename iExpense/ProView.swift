import StoreKit
import SwiftUI

struct ProView: View {
    @Environment(\.dismiss) private var dismiss
    let services: AppServices

    @State private var products: [Product] = []
    @State private var isLoading = true
    @State private var busy = false
    @State private var message: LocalizedStringKey?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        Image(systemName: "sparkles")
                            .font(.title2)
                            .foregroundStyle(Color.accentColor)
                            .accessibilityHidden(true)
                        Text("iExpense Pro").font(.largeTitle.bold())
                        Text("Unlock CSV export so you can open your expense history in a spreadsheet.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 12)
                }

                Section {
                    if services.hasPro {
                        Label("Pro is unlocked", systemImage: "checkmark.circle.fill")
                    } else if isLoading {
                        ProgressView("Loading purchase options…")
                    } else if products.isEmpty {
                        Button("Try Again") { Task { await load() } }
                            .disabled(busy)
                    } else {
                        ForEach(products) { product in
                            Button {
                                Task { await purchase(product.id) }
                            } label: {
                                LabeledContent(product.displayName, value: product.displayPrice)
                            }
                            .disabled(busy)
                        }
                    }
                    if let message { Text(message).font(.footnote).foregroundStyle(.secondary) }
                } footer: {
                    Text("One-time purchase. No subscription.")
                }

                Section {
                    Button("Restore Purchases") { Task { await restore() } }
                        .disabled(busy)
                    if let privacy = services.configuration.link("PrivacyURL") { Link("Privacy Policy", destination: privacy) }
                    if let terms = services.configuration.link("TermsURL") { Link("Terms of Use", destination: terms) }
                }
            }
            .navigationTitle("Upgrade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Done") { dismiss() } }
            }
            .task { await load() }
        }
    }

    private func load() async {
        guard !busy else { return }
        busy = true
        isLoading = true
        message = nil
        defer { busy = false; isLoading = false }
        await services.refreshPro()
        guard !services.hasPro else { return }
        do {
            products = try await services.offers()
        } catch {
            message = "Purchase options are unavailable. Please try again."
        }
    }

    private func purchase(_ id: String) async {
        guard !busy else { return }
        busy = true
        message = nil
        defer { busy = false }
        do {
            switch try await services.purchase(id) {
            case .unlocked: message = "CSV export is now available in Settings."
            case .pending: message = "Your purchase is pending. Check again after it is approved."
            case .cancelled: break
            }
        } catch {
            message = "The purchase could not be completed. Please try again."
        }
    }

    private func restore() async {
        guard !busy else { return }
        busy = true
        message = nil
        defer { busy = false }
        do {
            message = try await services.restore() ? "Your purchase was restored." : "No eligible purchase was found."
        } catch {
            message = "Purchases could not be restored. Please try again."
        }
    }
}
