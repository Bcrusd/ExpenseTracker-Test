//
//  iExpenseApp.swift
//  iExpense
//
//  Created by Bora Kulak on 11/10/2026.
//

import SwiftUI

@main
struct iExpenseApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @State private var services = AppServices()
    @AppStorage("analyticsOptIn") private var analyticsOptIn = false
    @AppStorage("diagnosticsOptIn") private var diagnosticsOptIn = false
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            Group {
                if hasCompletedOnboarding {
                    ContentView()
                } else {
                    WelcomeView {
                        hasCompletedOnboarding = true
                        services.track(.onboardingCompleted)
                    }
                }
            }
            .environment(services)
            .onChange(of: analyticsOptIn, initial: true) { _, enabled in
                services.setAnalyticsEnabled(enabled)
            }
            .onChange(of: diagnosticsOptIn, initial: true) { _, enabled in
                services.setDiagnosticsEnabled(enabled)
            }
            .task(id: scenePhase) {
                if scenePhase == .active { await services.refreshPro() }
            }
        }
    }
}
