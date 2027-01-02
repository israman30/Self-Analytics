//
//  Constants.swift
//  Self Analytics
//
//  Created by Israel Manzo on 7/10/25.
//

import Foundation

struct StorageProperties {
    static let notificationsEnabled = "notificationsEnabled"
    static let autoRefreshInterval = "autoRefreshInterval"
    static let showAlerts = "showAlerts"
    static let darkModeEnabled = "darkModeEnabled"
    static let weeklyHealthSummaryEnabled = "weeklyHealthSummaryEnabled"
    static let wideHealthScoreCardEnabled = "wideHealthScoreCardEnabled"
    static let didShowNotificationsPermissionPrompt = "didShowNotificationsPermissionPrompt"
    
    static let didShowWelcome = "didShowWelcome"
}

struct SettingViewLabels {
    static let notifications = "Notifications"
    static let autoRefreshTitle = "Auto Refresh"
    static let showAlerts = "Show Alerts"
    static let darkModeTitle = "Dark Mode"
    static let enableNotifications = "Enable Notifications"
    static let appSettings = "App Settings"
    static let autorefreshInterval = "Auto Refresh Interval"
    
    struct Icon {
        static let iphone = "iphone"
        static let bell_badge = "bell.badge"
        static let slider_horizontal_3 = "slider.horizontal.3"
        static let antenna_radiowaves_left_and_right = "antenna.radiowaves.left.and.right"
        static let chevron_right = "chevron.right"
        static let chart_bar_doc_horizontal = "chart.bar.doc.horizontal"
        static let info_circle = "info.circle"
        static let hand_raised = "hand.raised"
        static let doc_text = "doc.text"
        static let envelope = "envelope"
        static let questionmark_circle = "questionmark.circle"
        static let square_and_arrow_up = "square.and.arrow.up"
        static let externaldrive = "externaldrive"
    }
    
    struct TimeIntervar {
        static let two_seconds = "2 seconds"
        static let five_seconds = "5 seconds"
        static let ten_seconds = "10 seconds"
        static let thirty_seonconds = "30 seconds"
    }
    
    static let darkMode = "Dark Mode"
    static let about = "About"
    static let version = "Version"
    static let version_number = "1.0.1"
    static let build = "Build"
    static let build_number = "1"
    
    static let support = "Support"
    static let privacyPolicy = "Privacy Policy"
    static let termsOfService = "Terms of Service"
    static let contactSupport = "Contact Support"
    
    static let data = "Data"
    static let exportData = "Export Data"
    static let clearAllData = "Clear All Data"
    static let settings = "Settings"
    
    // Data Management Labels
    static let exportInProgress = "Exporting Data..."
    static let exportComplete = "Export Complete"
    static let exportFailed = "Export Failed"
    static let clearDataTitle = "Clear All Data"
    static let clearDataMessage = "This will permanently delete all your data including settings, history, and preferences. This action cannot be undone."
    static let clearDataConfirm = "Clear Data"
    static let clearDataCancel = "Cancel"
    static let clearingData = "Clearing Data..."
    static let dataCleared = "Data Cleared"
    static let shareExport = "Share Export"
    static let exportSuccess = "Data exported successfully"
    static let exportError = "Export Error"
    static let generalError = "Error"
    static let ok = "OK"
    
    static let deviceModel = "Model"
    static let systemVersion = "System Version"
    static let currentDevice = "Current Device"
    
    static let weeklyHealthSummary = "Weekly Health Summary"
    static let dataUsageSettings = "Data Usage Settings"
    static let activeLimits = "Active Limits"
    static let dataUsage = "Data Usage"
    static let dataUsageFooter = "Configure data usage limits and alerts to monitor your cellular and Wi-Fi data consumption."
    static let error = "Error"
    static let notificationsAreDisabled = "Notifications Are Disabled"
    static let openiOSSettings = "Open iOS Settings"
    static let toTurnThemOn = "To turn them on, open iOS Settings → Notifications → Self Analytics."
}

struct MainTabViewLabels {
    static let dashboard = "Dashboard"
    static let dataUsage = "Data Usage"
    static let history = "History"
    static let settings = "Settings"
    static let securityScan = "Security Scan"
    
    struct Icon {
        static let gauge = "gauge"
        static let network = "network"
        static let chart_line_uptrend_xyaxis = "chart.line.uptrend.xyaxis"
        static let gear = "gear"
        static let shield_lefthalf_filled = "shield.lefthalf.filled"
    }
    
    static let view_device_health_metrics_and_current_status = "View device health metrics and current status"
    static let view_data_usage_tracking_and_limits = "View data usage tracking and limits"
    static let view_historical_device_performance_data_and_trends = "View historical device performance data and trends"
    static let configure_app_settings_and_preferences = "Configure app settings and preferences"
    static let mainNavigation = "Main Navigation"
    static let navigate_between_dashboard_usage_history_and_settings = "Navigate between dashboard, data usage, security scan, and settings. Open device history from the data usage screen."
    static let enableNotifications = "Enable Notifications"
    static let requesting = "Requesting…"
    static let enable = "Enable"
    static let notNow = "Not Now"
    static let notificationDescription = "Get alerts for network changes, high CPU/memory, low storage, battery drain, and iOS update recommendations. You can change this any time in Settings."
    static let notificationsAreDisabled = "Notifications are Disabled"
    static let openiOSSettings = "Open iOS Settings"
    static let toTurnThemOn = "To turn them on, open iOS Settings → Notifications → Self Analytics."
    static let ok = "OK"
}

struct WelcomeViewLabels {
    static let icon = "sparkles"
    static let title = "Welcome to Device Health"
    static let description = "Monitor device health, track data usage, and review security signals in one place. Get clear trends, alerts, and recommendations to help keep your iPhone running smoothly."
    static let getStarted = "Get Started"
    static let navigationTitle = "Welcome"
    static let close = "Close"
}

struct HistoryViewLabels {
    static let history = "History"
    static let timeRange = "Time Range"
    static let healthScoreTrend = "Health Score Trend"
    
    static let time = "Time"
    static let score = "Score"
    static let value = "Value"
    
    static let chartRequiresiOS16OrLater = "Charts require iOS 16 or later."
    
    struct MetricChart {
        static let memoryUsage = "Memory Usage"
        static let cpuUsage = "CPU Usage"
        static let batteryLevel = "Battery Level"
        static let storageUsage = "Storage Usage"
        static let batteryAging = "Battery Maximum Capacity (30 Days)"
    }
    
    static let performanceSummary = "Performance Summary"
    
    struct SummaryRow {
        static let averageHealthScore = "Average Health Score"
        static let peakMemoryUsage = "Peak Memory Usage"
        static let peakCPUUsage = "Peak CPU Usage"
        static let lowestBatteryLevel = "Lowest Battery Level"
        static let dataPoints = "Data Points"
    }
    
    struct Icon {
        static let chart_line_uptrend_xyaxis = "chart.line.uptrend.xyaxis"
        static let arrow_up_circle_fill = "arrow.up.circle.fill"
        static let clock_fill = "clock.fill"
        static let chart_bar_doc_horizontal = "chart.bar.doc.horizontal"
        static let exclamationmark_triangle_fill = "exclamationmark.triangle.fill"
        static let checkmark_circle_fill = "checkmark.circle.fill"
        static let minus_circle_fill = "minus.circle.fill"
        static let arrow_up = "arrow.up"
        static let arrow_down = "arrow.down"
        static let minus = "minus"
    }

    static let average = "Average"
    static let peak = "Peak"
    static let current = "Current"
    
    static let aboveAverage = "Above average"
    static let belowAverage = "Below average"
    static let normalRange = "Normal Range"
}

struct DashboardViewLabels {
    static let deviceHealth = "Device Health"
    static let alerts = "Alerts"
    static let recommendations = "Recommendations"
    static let quickActions = "Quick Actions"
    static let cellularData = "Cellular Data"
    static let refresh = "Refresh"
    static let updated = "Updated"
    static let metrics = "Metrics"
    static let tapAMetricForDetails = "Tap a metric for details"
    static let loadingMetrics = "Loading metrics…"
    static let pullToRefreshHint = "Pull to refresh if it takes too long."
    static let loading = "Loading"
    static let yes = "Yes"
    static let no = "No"
    static let four = "4"
    
    static func moreAlerts(_ count: Int) -> String {
        "+\(count) more alerts"
    }
    
    static func moreRecommendations(_ count: Int) -> String {
        "+\(count) more recommendations"
    }
    
    struct MetricDetail {
        static let used = "Used"
        static let available = "Available"
        static let total = "Total"
        static let pressure = "Pressure"
        
        static let usage = "Usage"
        static let status = "Status"
        
        static let level = "Level"
        static let charging = "Charging"
        static let lowPowerMode = "Low Power Mode"
        static let health = "Health"
        
        static let connection = "Connection"
        static let download = "Download"
        static let upload = "Upload"
        
        static let freeSpace = "Free Space"
    }
    
    struct MetricCard {
        static let memory = "Memory"
        static let cpu = "CPU"
        static let battery = "Battery"
        static let storage = "Storage"
        static let network = "Network"
        static let available = "Available"
        static let highUsage = "High Usage"
        static let normal = "Normal"
        static let charging = "Charging"
        static let lowPowerMode = "Low Power Mode"
        static let freeSpace = "Free Space"
        static let noInternetConnection = "No Internet Connection"
        static let connected = "Connected"
        static let disconnected = "Disconnected"
        static let restored = "Connection Restored"
        static let wifiConnected = "Wi-Fi Connected"
        static let usingCellularData = "Using Cellular Data"
        static let ethernetConnected = "Ethernet Connected"
        static let attention = "Attention"
        static let needsAttention = "Needs attention"
        static let tapForDetails = "Tap for details"
    }
    
    struct Icon {
        static let memorychip = "memorychip"
        static let cpu = "cpu"
        static let externaldrive_fill = "externaldrive.fill"
        static let externaldrive = "externaldrive"
        static let arrow_clockwise = "arrow.clockwise"
        static let ellipsis_circle = "ellipsis.circle"
        static let clock = "clock"
        static let chevron_up = "chevron.up"
        static let chevron_down = "chevron.down"
        static let chevron_right = "chevron.right"
        static let circle_dotted = "circle.dotted"
        static let circle = "circle"
        static let checkmark = "checkmark"
        static let battery_100 = "battery.100"
        static let slider_horizontal_3 = "slider.horizontal.3"
        
        static let speedometer = "speedometer"
        static let trash = "trash"
        static let gear = "gear"
        static let apple_logo = "apple.logo"
        
        static let battery_100_bolt = "battery.100.bolt"
        static let battery_25 = "battery.25"
        static let battery_50 = "battery.50"
        static let battery_75 = "battery.75"
        
        static let wifi = "wifi"
        static let wifi_fill = "wifi"
        static let wifi_slash = "wifi.slash"
        static let antenna_radiowaves_left_and_right = "antenna.radiowaves.left.and.right"
        static let antenna_radiowaves_left_and_right_fill = "antenna.radiowaves.left.and.right.fill"
        static let network = "network"
        static let network_slash = "network.slash"
        static let exclamationmark_triangle = "exclamationmark.triangle"
        static let checkmark_circle = "checkmark.circle"
        static let antenna_radiowaves_left_and_right_circle_fill = "antenna.radiowaves.left.and.right.circle.fill"
        
        static let iphone = "iphone"
        
        static let star_fill = "star.fill"
        static let checkmark_circle_fill = "checkmark.circle.fill"
        static let exclamationmark_triangle_fill = "exclamationmark.triangle.fill"
        static let xmark_circle_fill = "xmark.circle.fill"
    }
    
    static let speedTest = "Speed Test"
    static let clearCache = "Clear Cache"
    static let setting = "Settings"
    static let appStore = "App Store"
    static let dataStorage = "Data Storage"
}

struct SpeedTestViewLabels {
    static let testingNetworkSpeed = "Testing network speed..."
    static let speedTestComplete = "Speed Test Complete"
    static let networkSpeedTest = "Network Speed Test"
    static let testInternetConnectionPerformance = "Test your internet connection speed to check performance"
    
    static let startTest = "Start Test"
    static let testAgain = "Test Again"
    
    static let done = "Done"
    static let speedTest = "Speed Test"
    
    static let download = "Download"
    static let upload = "Upload"
    
    static let networkTesting = "Network Testing"
    static let testAnyWiFiNetwork = "Test Any WiFi Network"
    static let checkCurrentNetworkPerformance = "Check your current network performance"
    static let testNow = "Test Now"
    static let currentNetwork = "Current Network"
    static let speed = "Speed"
    static let testHistory = "Test History"
    static let history = "History"
    
    struct Icon {
        static let checkmark_circle_fill = "checkmark.circle.fill"
        static let arrow_down_circle_fill = "arrow.down.circle.fill"
        static let arrow_up_circle_fill = "arrow.up.circle.fill"
        static let speedometer = "speedometer"
    }
    
    static let fast = "Fast"
    static let good = "Good"
    static let fair = "Fair"
    static let slow = "Slow"
}

struct MetricCardLabels {
    struct Icon {
        static let exclamationmark_triangle_fill = "exclamationmark.triangle.fill"
    }
}

struct HealthScoreCardLabels {
    static let score = "Score"
    static let deviceHealth = "Device Health"
    static let overallSystemPerformance = "Overall system performance"
    static let layout = "Health card layout"
    static let circularLayout = "Circular gauge"
    static let wideLayout = "Wide progress bar"
    static let hide = "hide"
    static let show = "show"
    static let performanceLevel = "Performance Level"
    static let lastUpdated = "Last Updated"
    static let refresh = "Refresh"
    
    static let optimalPerformance = "Optimal performance with all systems running smoothly"
    static let goodPerformance = "Good performance with minor optimizations possible"
    static let fairPerformance = "Fair performance, some improvements recommended"
    static let poorPerformance = "Poor performance, immediate attention needed"
    
    static let overallHealth = "Overall health"
    static let needsAttention = "Needs attention"
    static let excellent = "Excellent"
    
    struct Icon {
        static let heart_fill = "heart.fill"
        static let chevron_up = "chevron.up"
        static let chevron_down = "chevron.down"
        static let arrow_clockwise = "arrow.clockwise"
    }
}

struct AlertCardLabels {
    static let resolve = "Resolve"
    static let dismiss = "Dismiss"
    
    struct Icon {
        static let externaldrive_fill = "externaldrive.fill"
        static let memorychip = "memorychip"
        static let cpu = "cpu"
        static let battery_25 = "battery.25"
        static let battery_100 = "battery.100"
        static let wifi = "wifi"
        static let shield = "shield"
        static let antenna_radiowaves_left_and_right_circle_fill = "antenna.radiowaves.left.and.right.circle.fill"
    }
}

struct RecommendationCardLabels {
    struct Icon {
        static let checkmark_circle_fill = "checkmark.circle.fill"
    }
}

struct AlertServiceLabels {
    static let usingCellularData = "📱 Using Cellular Data"
    static let storageAlmostFull = "Storage Almost Full"
    static let highMemoryUsage = "High Memory Usage"
    static let highCPUUsage = "High CPU Usage"
    static let lowBattery = "Low Battery"
    static let poorBatteryHealth = "Poor Battery Health"
    static let slowNetworkConnection = "Slow Network Connection"
    
    static let clearAppCache = "Clear App Cache"
    static let reviewLargeFiles = "Review Large Files"
    static let enableLowPowerMode = "Enable Low Power Mode"
    static let runNetworkSpeedTest = "Run Network Speed Test"
    static let reviewAppPersmissions = "Review App Permissions"
    static let updateApps = "Update Apps"
    static let iOSUpdateAvailable = "iOS Update Available"
    
    static let free_up_space_by_clearing_cached_data_from_apps = "Free up space by clearing cached data from apps"
    static let clearCache = "Clear Cache"
    static let check_for_large_photos_videos_or_downloads_you_can_delete = "Check for large photos, videos, or downloads you can delete"
    static let reviewFiles = "Review Files"
    static let save_battery_by_enabling_low_power_mode = "Save battery by enabling Low Power Mode"
    static let enable = "Enable"
    static let check_your_actual_network_performance = "Check your actual network performance"
    static let testSpeed = "Test Speed"
    static let check_which_apps_have_access_to_your_data = "Check which apps have access to your data"
    static let review = "Review"
    static let keep_your_apps_updated_for_security_and_performance = "Keep your apps updated for security and performance"
    static let update = "Update"
    static let an_ios_update_is_available_with_security_improvements = "A new iOS update is available with security improvements"
    
    static let your_device_storage_is_running_low_Consider_clearing_some_space = "Your device storage is running low. Consider clearing some space."
    static let your_device_is_using_a_lot_of_memory_Consider_closing_some_apps = "Your device is using a lot of memory. Consider closing some apps."
}

struct SchemeURL {
    static let appStore = "itms-apps://itunes.apple.com/app/id"
}

struct CSVExportString {
    static let export_Date_App_Version_Build_Number_Device_Name_Device_Model_iOS_Version = "Export Date, App Version, Build Number, Device Name, Device Model, iOS Version"
    static let settings = "Settings"
    static let notifications_Enabled_Auto_Refresh_Interval_Show_Alerts_Dark_Mode_Enabled = "Notifications Enabled, Auto Refresh Interval, Show Alerts, Dark Mode Enabled"
    static let historicalData = "Historical Data"
    static let timestamp_Health_Score_Memory_Usage_percentage_CPU_Usage_percentage_Battery_Level_percentage_Storage_Usage = "Timestamp, Health Score, Memory Usage %,CPU Usage %, Battery Level %, Storage Usage %"
    static let alert = "Alert"
    static let timestamp_Type_Title_Message_Severity_Is_Resolved = "Timestamp,Type,Title,Message,Severity,Is Resolved"
    static let recommendations = "Recommendations"
    static let type_Title_Description_Action_Impact_Is_Completed = "Type,Title,Description,Action,Impact,Is Completed"
}

struct ContactSupportLabel {
    static let contactSupport = "Contact Support"
    static let contactMessage = "If you have any questions, issues, or feedback, please reach out to our support team. We're here to help!"
    
    struct Icon {
        static let envelope = "envelope"
        static let square_and_pencil = "square.and.pencil"
    }
    static let emailSupport = "Email Support"
    static let alertTitle = "Copied!"
    static let alertMessage = "Support email copied to clipboard."
    static let ok = "OK"
}

struct DataUsageLabels {
    static let loading = "Loading..."
    static let dataUsage = "Data Usage"
    static let dataLimits = "Data Limits"
    static let resetData = "Reset Data"
    static let statistics = "Statistics"
    static let cellular = "Cellular"
    static let wifi = "Wi-Fi"
    static let activeApps = "Active Apps"
    static let usingData = "Using Data"
    static let totalUsage = "Total Usage"
    static let allNetworks = "All Networks"
    static let usageTrend = "Usage Trend"
    static let time = "Time"
    static let usage = "Usage"
    static let chartsRequireiOS16orLater = "Charts require iOS 16 or later"
    static let chartPreview = "Chart Preview"
    static let dataUsageAlerts = "Data Usage Alerts"
    static let viewAll = "View All"
    static let topAppsByUsage = "Top Apps by Usage"
    static let viewAllApps = "View All Apps"
    static let manage = "Manage"
    static let noDataLimitsSet = "No data limits set"
    static let viewDetails = "View Details"
    static let averageDaily = "Average Daily"
    static let peakUsage = "Peak Usage"
    static let totalApps = "Total Apps"
    static let mostUsed = "Most Used"
    static let total = "Total"
    
    struct Icon {
        static let exclamationmark_triangle = "exclamationmark.triangle"
        static let arrow_clockwise = "arrow.clockwise"
        static let chart_bar_xaxis = "chart.bar.xaxis"
        static let ellipsis_circle = "ellipsis.circle"
        
        static let network = "network"
        static let antenna_radiowaves_left_and_right_circle_fill = "antenna.radiowaves.left.and.right.circle.fill"
        static let wifi = "wifi"
        static let apps_iphone = "apps.iphone"
        
        static let exclamationmark_triangle_fill = "exclamationmark.triangle.fill"
        static let chart_line_uptrend_xyaxis = "chart.line.uptrend.xyaxis"
        static let arrow_up_circle_fill = "arrow.up.circle.fill"
        static let star_fill = "star.fill"
        
        static let antenna_radiowaves_left_and_right = "antenna.radiowaves.left.and.right"
    }
}

struct DataLimitsSettingsViewLabels {
    static let dataUsageLimits = "Data Usage Limits"
    static let setDataUsageLimitsToReceiveAlertsWhenYouApproachYourMonthlyAllowance = "Set data usage limits to receive alerts when you approach your monthly allowance."
    static let addNewLimit = "Add New Limit"
    static let dataLimits = "Data Limits"
    static let done = "Done"
    
    static let edit = "Edit"
    
    static let cellularData = "Cellular Data"
    static let wiFiData = "Wi-Fi Data"
    static let totalData = "Total Data"
    static let daily = "Daily"
    static let weekly = "Weekly"
    static let monthly = "Monthly"
    static let limitType = "Limit Type"
    static let dataType = "Data Type"
    static let chooseWhichTypeOfDataUsageToLimit = "Choose which type of data usage to limit."
    static let limitAmount = "Limit Amount"
    static let limitValue = "Limit Value"
    static let setTheMaximumAmountOfDataUsageAllowed = "Set the maximum amount of data usage allowed."
    static let resetPeriod = "Reset Period"
    static let howOftenTheLimitResets = "How often the limit resets."
    static let warningAlert = "Warning Alert"
    static let at = "At"
    static let criticalAlert = "Critical Alert"
    static let alertThresholds = "Alert Thresholds"
    static let setWhenToReceiveAlertsAboutApproachingYourDataLimit = "Set when to receive alerts about approaching your data limit."
    static let addDataLimit = "Add Data Limit"
    static let cancel = "Cancel"
    static let save = "Save"
    static let enableLimit = "Enable Limit"
    static let status = "Status"
    static let editAlertLimit = "Edit Alert Limit"
}

struct SecurityLabels {
    static let connectedToAnOpenWiFiNetwork = "Connected to an Open Wi-Fi Network"
    static let your_current_WiFi_network_appears_to_lack_encryption_this_puts_your_data_at_risk = "Your current Wi-Fi network appears to lack encryption. This puts your data at risk."
    static let avoidOpenWiFiNetworks = "Avoid Open Wi-Fi Networks"
    static let switch_to_a_secure_WiFi_network_with_WPA2_WPA3_encryption_to_protectYour_data = "Switch to a secure Wi-Fi network with WPA2/WPA3 encryption to protect your data."
    static let noVPNConnectionDetected = "No VPN Connection Detected"
    static let your_device_is_not_connected_to_a_VPN_public_networks_may_expose_your_information = "Your device is not connected to a VPN. Public networks may expose your information."
    static let enableAVPNService = "Enable a VPN Service"
    static let consider_using_a_trusted_VPN_when_on_public_or_untrusted_networks_for_enhanced_privacy = "Consider using a trusted VPN when on public or untrusted networks for enhanced privacy."
    static let deviceAppearsJailbroken = "Device Appears Jailbroken"
    static let this_device_seems_to_be_jailbroken_which_exposes_it_to_security_risks = "This device seems to be jailbroken, which exposes it to security risks."
    static let avoidJailbrokenDevices = "Avoid Jailbroken Devices"
    static let restore_your_device_to_factory_settings_to_ensure_maximum_protection = "Restore your device to factory settings to ensure maximum protection."
    static let devicePasscodeNotSet = "Device Passcode Not Set"
    static let no_passcode_is_set_Anyone_with_your_device_can_access_your_data = "No passcode is set. Anyone with your device can access your data."
    static let setAPasscode = "Set a Passcode"
    static let enable_a_passcode_to_protect_your_device_from_unauthorized_access = "Enable a passcode to protect your device from unauthorized access."
    static let outdatediOSVersion = "Outdated iOS Version"
    static let your_device_is_running_an_older_version_of_iOS_Newer_versions_fix_known_vulnerabilities = "Your device is running an older version of iOS. Newer versions fix known vulnerabilities."
    static let updateiOS = "Update iOS"
    static let update_your_device_to_the_latest_iOS_version_for_maximum_protection = "Update your device to the latest iOS version for maximum protection."
    
    struct Icon {
        static let wifi_slash = "wifi.slash"
        static let lock_slash = "lock.slash"
        static let lock_shield = "lock.shield"
        static let network = "network"
        static let exclamationmark_triangle_fill = "exclamationmark.triangle.fill"
        static let arrow_uturn_backward = "arrow.uturn.backward"
        static let lock_open = "lock.open"
        static let lock = "lock"
        static let exclamationmark_circle_fill = "exclamationmark.circle.fill"
        static let arrow_down_circle_fill = "arrow.down.circle.fill"
    }
}

struct AccessibilityLabels {
    static let cellularData = "Cellular Data"
    static let tapToActivate = "Tap to activate"
    static let healthScoreTrendChart = "Health Score Trend Chart"
    static let tapToViewOurPrivacyPolicy = "Tap to view our privacy policy."
    static let tapToViewOurTermsOfService = "Tap to view our terms of service."
    static let tapToContactOurSupportTeam = "Tap to contact our support team."
    static let tapToExportYourData = "Tap to export your data."
    static let tapToClearAllYourData_thisActionCannotBeUndone = "Tap to clear all your data. This action cannot be undone"
    static let alert = "Alert"
    static let percent = "percent"
    static let completed = "Completed"
    static let moreActions = "More actions"
    static let expandAlerts = "Expand alerts"
    static let collapseAlerts = "Collapse alerts"
    static let expandRecommendations = "Expand recommendations"
    static let collapseRecommendations = "Collapse recommendations"
    static let layout = "Choose a circular gauge or a wide progress bar"
    static let doubleTapToToggleDetails = "Double tap to toggle detailed information"
    static let refresh = "Refresh health score"
    static let lastUpdated = "Last Updated"
    
    // Widget Accessibility
    static let deviceHealthWidget = "Device Health Widget"
    static let healthScore = "Health Score"
    static let batteryLevel = "Battery Level"
    static let memoryUsage = "Memory Usage"
    static let storageUsage = "Storage Usage"
    static let networkStatus = "Network Status"
    static let charging = "charging"
    static let excellent = "Excellent"
    static let good = "Good"
    static let fair = "Fair"
    static let poor = "Poor"
    
    // Chart Accessibility
    static let chartNotAvailable = "Chart not available"
    static let chartsRequireiOS16OrLater = "Charts require iOS 16 or later"
    static let performanceMetrics = "Performance Metrics"
    static let performanceSummary = "Performance Summary"
    static let dataPoints = "data points"
    static let aboveAverage = "Above average"
    static let belowAverage = "Below average"
    static let normalRange = "Normal range"
    
    // Navigation Accessibility
    static let mainNavigation = "Main Navigation"
    static let navigateBetweenSections = "Navigate between dashboard, history, and settings"
    static let viewDeviceHealthMetrics = "View device health metrics and current status"
    static let viewHistoricalData = "View historical device performance data and trends"
    static let configureAppSettings = "Configure app preferences and manage data"
    
    // Settings Accessibility
    static let enableNotificationsHint = "Enable or disable push notifications for device alerts"
    static let showAlertsHint = "Show or hide alert notifications in the app"
    static let autoRefreshIntervalHint = "Select how often the app should refresh device metrics"
    static let deviceModel = "Device Model"
    static let systemVersion = "System Version"
    static let appVersion = "App Version"
    static let buildNumber = "Build Number"
    
    // Progress Indicators
    static let exportInProgress = "Export in progress"
    static let clearingInProgress = "Clearing in progress"
    static let exportingDataPleaseWait = "Exporting data, please wait"
    static let clearingAllDataPleaseWait = "Clearing all data, please wait"
    
    // History View
    static let deviceHistory = "Device History"
    static let view_historical_device_performance_data_and_trends = "View historical device performance data and trends"
    static let select_the_time_period_for_historical_data = "Select the time period for historical data"
    static let shows_health_score_trends_over_the_selected_time_period = "Shows health score trends over the selected time period"
    static let performanceMetricsCharts = "Performance Metrics Charts"
    static let detailed_charts_showing_memory_CPU_battery_and_storage_usage_over_time = "Detailed charts showing memory, CPU, battery, and storage usage over time"
    static let summary_of_key_performance_metrics_including_average_health_score_peak_usage_and_data_points = "Summary of key performance metrics including average health score, peak usage, and data points"
    
    // Settings
    static let weeklyHealthSummaryHint = "Sunday morning notification with your device health summary"
    static let dataUsageSettingsHint = "Configure data usage limits and alerts"
    
    static let startNetworkSpeedTest = "Starts the network speed test"
}

struct AccessibilityHints {
    static let enable_or_disable_push_notifications_for_device_alerts = "Enable or disable push notifications for device alerts"
    static let show_or_hide_alert_notifications_in_the_app = "Show or hide alert notifications in the app"
    static let select_how_often_the_app_should_refresh_device_metrics = "Select how often the app should refresh device metrics"
    static let configure_app_preferences_and_manage_data = "Configure app preferences and manage data"
    static let noTestHistoryAvailable = "No test history available"
    static let viewPastSpeedTestResults = "View past speed test results"
    static let closeSpeedTestView = "Closes the speed test view"
}

struct NotificationPermissionPromptViewLabels {
    
    static let enableNotifications  = "Enable Notifications"
    static let notificationDescription = "Get alerts for network changes, high CPU/memory, low storage, battery drain, and iOS update recommendations. You can change this any time in Settings."
    static let notificationsDisabled = "Notifications are currently disabled for Self Analytics."
    static let openSettingsInstructions = "To turn them on, open iOS Settings → Notifications → Self Analytics."
    static let openSettingsButton = "Open iOS Settings"
    static let requesting = "Requesting…"
    static let notNow = "Not Now"
    static let notificationsTitle = "Notifications"
    static let close = "Close"
    
    struct Icon {
        static let bell_badge_fill = "bell.badge.fill"
    }
}
