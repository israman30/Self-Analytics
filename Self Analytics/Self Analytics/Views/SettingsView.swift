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
                Section {
                    HStack {
                        Text(SettingViewLabels.deviceModel)
                        Spacer()
                        Text(deviceInformation.getDeviceName())
                            .foregroundStyle(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(
                        "Device Model: \(deviceInformation.getDeviceName())"
                    )
                    
                    HStack {
                        Text(SettingViewLabels.systemVersion)
                        Spacer()
                        Text(deviceInformation.getDeviceModel())
                            .foregroundStyle(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel(
                        "System Version: \(deviceInformation.getDeviceModel())"
                    )
                    
                } header: {
                    Label(SettingViewLabels.currentDevice, systemImage: SettingViewLabels.Icon.iphone)
                        .accessibilityAddTraits(.isHeader)
                }
                
                Section {
                    Toggle(SettingViewLabels.enableNotifications, isOn: $notificationsEnabled)
                        .accessibilityLabel(SettingViewLabels.enableNotifications)
                        .accessibilityHint(
                            AccessibilityHints.enable_or_disable_push_notifications_for_device_alerts
                        )
                        .onChange(of: notificationsEnabled) { _, newValue in
                            if newValue {
                                Task {
                                    let granted = await ProactiveNotificationService.shared.handleUserEnabledNotifications()
                                    if !granted {
                                        await MainActor.run {
                                            notificationsEnabled = false
                                            showNotificationsDeniedAlert = true
                                        }
                                    }
                                }
                            } else {
                                ProactiveNotificationService.shared.handleUserDisabledNotifications()
                            }
                        }
                    
                    if notificationsEnabled {
                        Toggle(SettingViewLabels.showAlerts, isOn: $showAlerts)
                            .accessibilityLabel(SettingViewLabels.showAlerts)
                            .accessibilityHint(
                                AccessibilityHints.show_or_hide_alert_notifications_in_the_app
                            )
                        
                        Toggle(SettingViewLabels.weeklyHealthSummary, isOn: $weeklyHealthSummaryEnabled)
                            .onChange(of: weeklyHealthSummaryEnabled) { _, _ in
                                Task { await ProactiveNotificationService.shared.refreshScheduling() }
                            }
                            .accessibilityLabel(SettingViewLabels.weeklyHealthSummary)
                            .accessibilityHint(AccessibilityLabels.weeklyHealthSummaryHint)
                    }
                } header: {
                    Label(SettingViewLabels.notifications, systemImage: SettingViewLabels.Icon.bell_badge)
                        .accessibilityAddTraits(.isHeader)
                }
                
                Section {
                    Picker(SettingViewLabels.autorefreshInterval, selection: $autoRefreshInterval) {
                        Text(SettingViewLabels.TimeIntervar.two_seconds)
                            .tag(2.0)
                        Text(SettingViewLabels.TimeIntervar.five_seconds)
                            .tag(5.0)
                        Text(SettingViewLabels.TimeIntervar.ten_seconds)
                            .tag(10.0)
                        Text(SettingViewLabels.TimeIntervar.thirty_seonconds)
                            .tag(30.0)
                    }
                    .accessibilityLabel(SettingViewLabels.autorefreshInterval)
                    .accessibilityHint(
                        AccessibilityHints.select_how_often_the_app_should_refresh_device_metrics
                    )
                    
                } header: {
                    Label(SettingViewLabels.appSettings, systemImage: SettingViewLabels.Icon.slider_horizontal_3)
                        .accessibilityAddTraits(.isHeader)
                }
                
                Section {
                    Button {
                        activeSheet = .dataUsageSettings
                    } label: {
                        HStack {
                            Label(SettingViewLabels.dataUsageSettings, systemImage: SettingViewLabels.Icon.antenna_radiowaves_left_and_right)
                            Spacer()
                            Image(systemName: SettingViewLabels.Icon.chevron_right)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(SettingViewLabels.dataUsageSettings)
                    .accessibilityHint(AccessibilityLabels.dataUsageSettingsHint)
                    .accessibilityAddTraits(.isButton)
                    
                    HStack {
                        Text(SettingViewLabels.activeLimits)
                        Spacer()
                        Text("\(dataUsageService.dataUsageLimits.filter { $0.isEnabled }.count)")
                            .foregroundColor(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Active data usage limits: \(dataUsageService.dataUsageLimits.filter { $0.isEnabled }.count)")
                    
                    HStack {
                        Text(SettingViewLabels.activeLimits)
                        Spacer()
                        Text("\(dataUsageService.activeAlerts.filter { !$0.isRead }.count)")
                            .foregroundColor(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Active data usage alerts: \(dataUsageService.activeAlerts.filter { !$0.isRead }.count)")
                    
                } header: {
                    Label(SettingViewLabels.dataUsage, systemImage: SettingViewLabels.Icon.chart_bar_doc_horizontal)
                        .accessibilityAddTraits(.isHeader)
                } footer: {
                    Text(SettingViewLabels.dataUsageFooter)
                }
                
                Section {
                    HStack {
                        Text(SettingViewLabels.version)
                        Spacer()
                        Text(SettingViewLabels.version_number)
                            .foregroundColor(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("App Version: \(SettingViewLabels.version_number)")
                    
                    HStack {
                        Text(SettingViewLabels.build)
                        Spacer()
                        Text(SettingViewLabels.build_number)
                            .foregroundColor(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Build Number: \(SettingViewLabels.build_number)")
                } header: {
                    Label(SettingViewLabels.about, systemImage: SettingViewLabels.Icon.info_circle)
                        .accessibilityAddTraits(.isHeader)
                }
                
                Section {
                    Button {
                        activeSheet = .privacyPolicy
                    } label: {
                        HStack {
                            Label(SettingViewLabels.privacyPolicy, systemImage: SettingViewLabels.Icon.hand_raised)
                            Spacer()
                            Image(systemName: SettingViewLabels.Icon.chevron_right)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(SettingViewLabels.privacyPolicy)
                    .accessibilityHint(AccessibilityLabels.tapToViewOurPrivacyPolicy)
                    .accessibilityAddTraits(.isButton)
                    
                    Button {
                        activeSheet = .termsOfService
                    } label: {
                        HStack {
                            Label(SettingViewLabels.termsOfService, systemImage: SettingViewLabels.Icon.doc_text)
                            Spacer()
                            Image(systemName: SettingViewLabels.Icon.chevron_right)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(SettingViewLabels.termsOfService)
                    .accessibilityHint(AccessibilityLabels.tapToViewOurTermsOfService)
                    .accessibilityAddTraits(.isButton)
                    
                    Button {
                        activeSheet = .contactSupport
                    } label: {
                        HStack {
                            Label(SettingViewLabels.contactSupport, systemImage: SettingViewLabels.Icon.envelope)
                            Spacer()
                            Image(systemName: SettingViewLabels.Icon.chevron_right)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(SettingViewLabels.contactSupport)
                    .accessibilityHint(AccessibilityLabels.tapToContactOurSupportTeam)
                    .accessibilityAddTraits(.isButton)
                } header: {
                    Label(SettingViewLabels.support, systemImage: SettingViewLabels.Icon.questionmark_circle)
                        .accessibilityAddTraits(.isHeader)
                }
                
                Section {
                    Button {
                        Task { await exportData() }
                    } label: {
                        Label(SettingViewLabels.exportData, systemImage: SettingViewLabels.Icon.square_and_arrow_up)
                    }
                    .disabled(dataManagementService.isExporting)
                    .accessibilityLabel(SettingViewLabels.exportData)
                    .accessibilityHint(AccessibilityLabels.tapToExportYourData)
                    .accessibilityAddTraits(.isButton)
                    
                    if dataManagementService.isExporting {
                        HStack {
                            ProgressView()
                                .scaleEffect(0.8)
                                .accessibilityLabel(AccessibilityLabels.exportInProgress)
                            Text(SettingViewLabels.exportInProgress)
                                .foregroundColor(.secondary)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel(AccessibilityLabels.exportingDataPleaseWait)
                    }
                    
                    Button(SettingViewLabels.clearAllData, role: .destructive) {
                        showingClearDataAlert = true
                    }
                    .disabled(dataManagementService.isClearing)
                    .accessibilityLabel(SettingViewLabels.clearAllData)
                    .accessibilityHint(AccessibilityLabels.tapToClearAllYourData_thisActionCannotBeUndone)
                    .accessibilityAddTraits(.isButton)
                    
                    if dataManagementService.isClearing {
                        HStack {
                            ProgressView()
                                .scaleEffect(0.8)
                                .accessibilityLabel(AccessibilityLabels.clearingInProgress)
                            Text(SettingViewLabels.clearingData)
                                .foregroundColor(.secondary)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel(AccessibilityLabels.clearingInProgress)
                    }
                } header: {
                    Label(SettingViewLabels.data, systemImage: SettingViewLabels.Icon.externaldrive)
                        .accessibilityAddTraits(.isHeader)
                }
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
