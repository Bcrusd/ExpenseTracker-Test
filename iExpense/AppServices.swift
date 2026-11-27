import Foundation
import Observation
import StoreKit
import Adapty
import AmplitudeSwift
import FirebaseCore
import FirebaseCrashlytics

struct ServiceConfiguration {
    private let values: [String: String]

    init(bundle: Bundle = .main) {
        if let url = bundle.url(forResource: "iExpenseServices", withExtension: "plist"),
           let data = try? Data(contentsOf: url),
           let settings = try? PropertyListDecoder().decode([String: String].self, from: data) {
            values = settings
        } else {
            values = [:]
        }
    }

    func value(_ key: String) -> String? {
        guard let value = values[key]?.trimmingCharacters(in: .whitespacesAndNewlines), !value.isEmpty else { return nil }
        return value
    }

    func link(_ key: String) -> URL? {
        guard let value = value(key), let url = URL(string: value),
              url.scheme == "https", url.host != nil else { return nil }
        return url
    }
}

enum AppEvent: String {
    case onboardingCompleted = "onboarding_completed"
    case expenseCreated = "expense_created"
    case expenseEdited = "expense_edited"
    case receiptRead = "receipt_scan_completed"
    case paywallViewed = "paywall_viewed"
    case purchaseCompleted = "purchase_completed"
}

@Observable
final class AppServices {
    let configuration = ServiceConfiguration()
    private(set) var hasPro = false
    @ObservationIgnored private var activation: Task<Void, Error>?
    @ObservationIgnored private var products: [String: AdaptyPaywallProduct] = [:]
    @ObservationIgnored private var analytics: Amplitude?
    @ObservationIgnored private var diagnosticsEnabled = false

    private let accessLevel = "pro"

    var proConfigured: Bool {
        configuration.value("AdaptyPublicSDKKey") != nil
            && configuration.value("AdaptyPlacementID") != nil
            && configuration.link("PrivacyURL") != nil
            && configuration.link("TermsURL") != nil
    }

    var analyticsConfigured: Bool { configuration.value("AmplitudeAPIKey") != nil }

    private var firebaseConfigurationPath: String? {
        Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist")
    }

    var diagnosticsConfigured: Bool { firebaseConfigurationPath != nil }

    func refreshPro() async {
        guard proConfigured else { return }
        do {
            try await activatePurchases()
            let profile = try await Adapty.getProfile()
            apply(profile)
        } catch {
            // Keep access already confirmed in this session during transient failures.
        }
    }

    func offers() async throws -> [Product] {
        try await activatePurchases()
        guard let placement = configuration.value("AdaptyPlacementID") else { throw ServiceError.notConfigured }
        let flow = try await Adapty.getFlow(placementId: placement)
        let adaptyProducts = try await Adapty.getPaywallProducts(flow: flow)
        let ids = Set(adaptyProducts.map(\.vendorProductId))
        // This screen sells a one-time unlock. Never show recurring products with this copy.
        let storeProducts = try await Product.products(for: ids).filter { $0.type == .nonConsumable }
        let available = Set(storeProducts.map(\.id))
        products = Dictionary(adaptyProducts.filter { available.contains($0.vendorProductId) }
            .map { ($0.vendorProductId, $0) }, uniquingKeysWith: { first, _ in first })
        guard !storeProducts.isEmpty else { throw ServiceError.noOffers }
        try? await Adapty.logShowFlow(flow)
        track(.paywallViewed)
        return storeProducts.sorted { $0.price < $1.price }
    }

    func purchase(_ productID: String) async throws -> PurchaseOutcome {
        guard let product = products[productID] else { throw ServiceError.noOffers }
        switch try await Adapty.makePurchase(product: product) {
        case .userCancelled: return .cancelled
        case .pending: return .pending
        case .success(let profile, _):
            apply(profile)
            if hasPro { track(.purchaseCompleted) }
            return hasPro ? .unlocked : .pending
        @unknown default:
            return .pending
        }
    }

    func restore() async throws -> Bool {
        try await activatePurchases()
        apply(try await Adapty.restorePurchases())
        return hasPro
    }

    func setAnalyticsEnabled(_ enabled: Bool) {
        guard let key = configuration.value("AmplitudeAPIKey") else { return }
        if enabled, analytics == nil {
            analytics = Amplitude(configuration: Configuration(
                apiKey: key,
                trackingOptions: TrackingOptions().disableTrackIDFV(),
                enableCoppaControl: true,
                autocapture: [],
                enableAutoCaptureRemoteConfig: false,
                enableDiagnostics: false
            ))
        }
        analytics?.configuration.optOut = !enabled
    }

    func track(_ event: AppEvent) {
        // Only these event names are sent. Expense values, images, and receipt text stay local.
        analytics?.track(eventType: event.rawValue)
    }

    func setDiagnosticsEnabled(_ enabled: Bool) {
        diagnosticsEnabled = enabled
        guard let path = firebaseConfigurationPath else { return }
        if FirebaseApp.app() == nil {
            guard enabled, let options = FirebaseOptions(contentsOfFile: path),
                  options.bundleID == Bundle.main.bundleIdentifier else { return }
            FirebaseApp.configure(options: options)
        }
        Crashlytics.crashlytics().setCrashlyticsCollectionEnabled(enabled)
    }

    func reportReceiptReadFailure() {
        guard diagnosticsEnabled, FirebaseApp.app() != nil else { return }
        // Record a fixed error; never forward the source error or a receipt.
        Crashlytics.crashlytics().record(error: NSError(domain: "iExpense.Receipt", code: 1))
    }

    private func activatePurchases() async throws {
        guard proConfigured, let key = configuration.value("AdaptyPublicSDKKey") else {
            throw ServiceError.notConfigured
        }
        if let activation {
            try await activation.value
            return
        }
        let task = Task {
            let config = AdaptyConfiguration.builder(withAPIKey: key)
                .with(idfaCollectionDisabled: true)
                .with(ipAddressCollectionDisabled: true)
                .build()
            try await Adapty.activate(with: config)
        }
        activation = task
        do {
            try await task.value
        } catch {
            activation = nil
            throw error
        }
    }

    private func apply(_ profile: AdaptyProfile) {
        hasPro = profile.accessLevels[accessLevel]?.isActive == true
    }

    enum PurchaseOutcome { case cancelled, pending, unlocked }
    enum ServiceError: Error { case notConfigured, noOffers }
}
