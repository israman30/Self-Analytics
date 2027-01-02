//
//  SettingsView.swift
//  Self Analytics
//
//  Created by Israel Manzo on 7/10/25.
//

import SwiftUI
import UIKit

/// Sheets presented from Settings.
///
/// Uses `Identifiable` so SwiftUI sheet presentation is driven by a single source of truth (`activeSheet`).
enum SettingsSheet: Identifiable {
    case privacyPolicy
    case termsOfService
    case contactSupport
    case dataUsageSettings

    var id: Int {
        switch self {
        case .privacyPolicy: return 0
        case .termsOfService: return 1
        case .contactSupport: return 2
        case .dataUsageSettings: return 3
        }
    }
}

/// App settings + support + data management.
///
/// **Notification behavior**
/// - The toggle drives both the in-app preference and the system authorization flow via `ProactiveNotificationService`.
/// - When authorization is denied, Settings provides a deep link to iOS Settings for recovery.
struct SettingsView: View {
    @AppStorage(StorageProperties.notificationsEnabled) private var notificationsEnabled = true
    @AppStorage(StorageProperties.autoRefreshInterval) private var autoRefreshInterval = 5.0
    @AppStorage(StorageProperties.showAlerts) private var showAlerts = true
    @AppStorage(StorageProperties.weeklyHealthSummaryEnabled) private var weeklyHealthSummaryEnabled = true
    
    @State private var activeSheet: SettingsSheet?
    @StateObject private var dataManagementService = DataManagementService()
    @State private var showingClearDataAlert = false
    @State private var showingExportSheet = false
    @State private var exportURLs: [URL] = []
    @State private var showingErrorAlert = false
    @State private var errorMessage = ""
    @State private var showNotificationsDeniedAlert = false
    @StateObject private var dataUsageService = DataUsageService()
    private var deviceInformation = DeviceInformation()
    
    @Environment(\.openURL) private var openURL
    
    var body: some View {
        NavigationStack {
            Form {
                SettingsFormSections(
                    notificationsEnabled: $notificationsEnabled,
                    autoRefreshInterval: $autoRefreshInterval,
                    showAlerts: $showAlerts,
                    weeklyHealthSummaryEnabled: $weeklyHealthSummaryEnabled,
                    activeSheet: $activeSheet,
                    dataUsageService: dataUsageService,
                    dataManagementService: dataManagementService,
                    onExport: { Task { await exportData() } },
                    onClear: { showingClearDataAlert = true },
                    onNotificationsDenied: { showNotificationsDeniedAlert = true }
                )
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .accessibilityElement(children: .contain)
            .accessibilityLabel(SettingViewLabels.settings)
            .accessibilityHint(AccessibilityHints.configure_app_preferences_and_manage_data)
            .sheet(item: $activeSheet) { sheet in
                switch sheet {
                case .privacyPolicy:
                    PrivacyPolicyView()
                case .termsOfService:
                    TermsOfServiceView()
                case .contactSupport:
                    ContactSupport()
                case .dataUsageSettings:
                    DataLimitsSettingsView(dataUsageService: dataUsageService)
                }
            }
            .sheet(isPresented: $showingExportSheet) {
                if !exportURLs.isEmpty {
                    ShareSheet(activityItems: exportURLs)
                }
            }
            .alert(SettingViewLabels.clearDataTitle, isPresented: $showingClearDataAlert) {
                Button(SettingViewLabels.clearDataCancel, role: .cancel) { }
                Button(SettingViewLabels.clearDataConfirm, role: .destructive) {
                    Task {
                        await clearAllData()
                    }
                }
            } message: {
                Text(SettingViewLabels.clearDataMessage)
            }
            .alert(SettingViewLabels.error, isPresented: $showingErrorAlert) {
                Button(SettingViewLabels.ok, role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
            .alert(SettingViewLabels.notificationsAreDisabled, isPresented: $showNotificationsDeniedAlert) {
                Button(SettingViewLabels.openiOSSettings) {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        openURL(url)
                    }
                }
                Button(SettingViewLabels.ok, role: .cancel) {}
            } message: {
                Text(SettingViewLabels.toTurnThemOn)
            }
            .navigationTitle(SettingViewLabels.settings)
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Helper Methods
    
    private func exportData() async {
        do {
            let urls = try await dataManagementService.exportData()
            exportURLs = urls
            showingExportSheet = true
        } catch {
            errorMessage = SettingViewLabels.exportError
            showingErrorAlert = true
        }
    }
    
    private func clearAllData() async {
        await dataManagementService.clearAllData()
        // Reset local state
        notificationsEnabled = true
        autoRefreshInterval = 5.0
        showAlerts = true
    }
    
    private struct SettingsFormSections: View {
        @Binding var notificationsEnabled: Bool
        @Binding var autoRefreshInterval: Double
        @Binding var showAlerts: Bool
        @Binding var weeklyHealthSummaryEnabled: Bool
        @Binding var activeSheet: SettingsSheet?
        @ObservedObject var dataUsageService: DataUsageService
        @ObservedObject var dataManagementService: DataManagementService
        let onExport: () -> Void
        let onClear: () -> Void
        let onNotificationsDenied: () -> Void
        private let deviceInformation = DeviceInformation()

        var body: some View {
            Group {
                deviceSection
                notificationsSection
                appSettingsSection
                dataUsageSection
                aboutSection
                supportSection
                dataManagementSection
            }
        }

        private var deviceSection: some View {
            Section {
                infoRow(SettingViewLabels.deviceModel, value: deviceInformation.getDeviceName(), label: "Device Model")
                infoRow(SettingViewLabels.systemVersion, value: deviceInformation.getDeviceModel(), label: "System Version")
            } header: {
                Label(SettingViewLabels.currentDevice, systemImage: SettingViewLabels.Icon.iphone)
            }
        }

        private var notificationsSection: some View {
            Section {
                Toggle(SettingViewLabels.enableNotifications, isOn: $notificationsEnabled)
                    .accessibilityHint(AccessibilityHints.enable_or_disable_push_notifications_for_device_alerts)
                    .onChange(of: notificationsEnabled) { _, enabled in
                        if enabled {
                            Task {
                                let granted = await ProactiveNotificationService.shared.handleUserEnabledNotifications()
                                if !granted {
                                    await MainActor.run {
                                        notificationsEnabled = false
                                        onNotificationsDenied()
                                    }
                                }
                            }
                        } else {
                            ProactiveNotificationService.shared.handleUserDisabledNotifications()
                        }
                    }
                if notificationsEnabled {
                    Toggle(SettingViewLabels.showAlerts, isOn: $showAlerts)
                        .accessibilityHint(AccessibilityHints.show_or_hide_alert_notifications_in_the_app)
                    Toggle(SettingViewLabels.weeklyHealthSummary, isOn: $weeklyHealthSummaryEnabled)
                        .onChange(of: weeklyHealthSummaryEnabled) { _, _ in
                            Task { await ProactiveNotificationService.shared.refreshScheduling() }
                        }
                        .accessibilityHint(AccessibilityLabels.weeklyHealthSummaryHint)
                }
            } header: {
                Label(SettingViewLabels.notifications, systemImage: SettingViewLabels.Icon.bell_badge)
            }
        }

        private var appSettingsSection: some View {
            Section {
                Picker(SettingViewLabels.autorefreshInterval, selection: $autoRefreshInterval) {
                    Text(SettingViewLabels.TimeIntervar.two_seconds).tag(2.0)
                    Text(SettingViewLabels.TimeIntervar.five_seconds).tag(5.0)
                    Text(SettingViewLabels.TimeIntervar.ten_seconds).tag(10.0)
                    Text(SettingViewLabels.TimeIntervar.thirty_seonconds).tag(30.0)
                }
                .accessibilityHint(AccessibilityHints.select_how_often_the_app_should_refresh_device_metrics)
            } header: {
                Label(SettingViewLabels.appSettings, systemImage: SettingViewLabels.Icon.slider_horizontal_3)
            }
        }

        private var dataUsageSection: some View {
            Section {
                Button { activeSheet = .dataUsageSettings } label: {
                    Label(SettingViewLabels.dataUsageSettings, systemImage: SettingViewLabels.Icon.antenna_radiowaves_left_and_right)
                }
                infoRow(SettingViewLabels.activeLimits, value: "\(dataUsageService.dataUsageLimits.filter { $0.isEnabled }.count)", label: "Active data usage limits")
                infoRow(SettingViewLabels.activeLimits, value: "\(dataUsageService.activeAlerts.filter { !$0.isRead }.count)", label: "Active data usage alerts")
            } header: {
                Label(SettingViewLabels.dataUsage, systemImage: SettingViewLabels.Icon.chart_bar_doc_horizontal)
            } footer: {
                Text(SettingViewLabels.dataUsageFooter)
            }
        }

        private var aboutSection: some View {
            Section {
                infoRow(SettingViewLabels.version, value: SettingViewLabels.version_number, label: "App Version")
                infoRow(SettingViewLabels.build, value: SettingViewLabels.build_number, label: "Build Number")
            } header: {
                Label(SettingViewLabels.about, systemImage: SettingViewLabels.Icon.info_circle)
            }
        }

        private var supportSection: some View {
            Section {
                disclosureRow(SettingViewLabels.privacyPolicy, icon: SettingViewLabels.Icon.hand_raised) { activeSheet = .privacyPolicy }
                disclosureRow(SettingViewLabels.termsOfService, icon: SettingViewLabels.Icon.doc_text) { activeSheet = .termsOfService }
                disclosureRow(SettingViewLabels.contactSupport, icon: SettingViewLabels.Icon.envelope) { activeSheet = .contactSupport }
            } header: {
                Label(SettingViewLabels.support, systemImage: SettingViewLabels.Icon.questionmark_circle)
            }
        }

        private var dataManagementSection: some View {
            Section {
                Button(action: onExport) {
                    Label(SettingViewLabels.exportData, systemImage: SettingViewLabels.Icon.square_and_arrow_up)
                }
                .disabled(dataManagementService.isExporting)
                if dataManagementService.isExporting { progressRow(SettingViewLabels.exportInProgress) }
                Button(SettingViewLabels.clearAllData, role: .destructive, action: onClear)
                    .disabled(dataManagementService.isClearing)
                if dataManagementService.isClearing { progressRow(SettingViewLabels.clearingData) }
            } header: {
                Label(SettingViewLabels.data, systemImage: SettingViewLabels.Icon.externaldrive)
            }
        }

        private func infoRow(_ title: String, value: String, label: String) -> some View {
            HStack {
                Text(title)
                Spacer()
                Text(value).foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(label): \(value)")
        }

        private func disclosureRow(_ title: String, icon: String, action: @escaping () -> Void) -> some View {
            Button(action: action) {
                Label(title, systemImage: icon)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)
        }

        private func progressRow(_ title: String) -> some View {
            HStack {
                ProgressView().scaleEffect(0.8)
                Text(title).foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
        }
    }
}

// MARK: - ShareSheet

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    SettingsView()
}
