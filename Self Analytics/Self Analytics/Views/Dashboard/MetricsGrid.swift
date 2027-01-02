import SwiftUI

/// Metrics displayed in the dashboard grid and their associated detail-sheet identity.
enum DashboardMetricKind: String, Identifiable {
    case memory
    case cpu
    case battery
    case storage
    case network
    case available

    var id: String { rawValue }

    var title: String {
        switch self {
        case .memory: return DashboardViewLabels.MetricCard.memory
        case .cpu: return DashboardViewLabels.MetricCard.cpu
        case .battery: return DashboardViewLabels.MetricCard.battery
        case .storage: return DashboardViewLabels.MetricCard.storage
        case .network: return DashboardViewLabels.MetricCard.network
        case .available: return DashboardViewLabels.MetricCard.available
        }
    }

    var systemImage: String {
        switch self {
        case .memory: return DashboardViewLabels.Icon.memorychip
        case .cpu: return DashboardViewLabels.Icon.cpu
        case .battery: return DashboardViewLabels.Icon.battery_100
        case .storage: return DashboardViewLabels.Icon.externaldrive_fill
        case .network: return DashboardViewLabels.Icon.wifi_fill
        case .available: return DashboardViewLabels.Icon.externaldrive
        }
    }
}

struct MetricsGrid: View {
    let health: DeviceHealth?
    let onMetricSelected: (DashboardMetricKind) -> Void

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            if let health {
                metricCard(for: .memory, health: health)
                metricCard(for: .cpu, health: health)
                metricCard(for: .battery, health: health)
                metricCard(for: .storage, health: health)
                metricCard(for: .network, health: health)
                metricCard(for: .available, health: health)
            } else {
                ForEach(0..<6, id: \.self) { _ in
                    MetricCard(
                        title: DashboardViewLabels.loading,
                        value: "—",
                        subtitle: nil,
                        color: .blue,
                        icon: DashboardViewLabels.Icon.circle_dotted
                    )
                    .redacted(reason: .placeholder)
                }
            }
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private func metricCard(for kind: DashboardMetricKind, health: DeviceHealth) -> some View {
        Button {
            onMetricSelected(kind)
        } label: {
            cardContent(for: kind, health: health)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func cardContent(for kind: DashboardMetricKind, health: DeviceHealth) -> some View {
        switch kind {
        case .memory:
            MetricCard(
                title: kind.title,
                value: ByteCountFormatter.string(fromByteCount: Int64(health.memory.usedMemory), countStyle: .memory),
                subtitle: "of \(ByteCountFormatter.string(fromByteCount: Int64(health.memory.totalMemory), countStyle: .memory))",
                percentage: health.memory.usagePercentage,
                color: health.memory.isHighUsage ? .orange : .blue,
                icon: kind.systemImage,
                isAlert: health.memory.isHighUsage
            )
        case .cpu:
            MetricCard(
                title: kind.title,
                value: "\(String(format: "%.1f", health.cpu.usagePercentage))%",
                subtitle: health.cpu.isHighUsage ? DashboardViewLabels.MetricCard.highUsage : DashboardViewLabels.MetricCard.normal,
                percentage: health.cpu.usagePercentage,
                color: health.cpu.isHighUsage ? .orange : .green,
                icon: kind.systemImage,
                isAlert: health.cpu.isHighUsage
            )
        case .battery:
            MetricCard(
                title: kind.title,
                value: "\(String(format: "%.0f", health.battery.level * 100))%",
                subtitle: batterySubtitle(for: health.battery),
                percentage: Double(health.battery.level) * 100,
                color: batteryColor(for: health.battery),
                icon: batteryIcon(for: health.battery),
                isAlert: health.battery.isLowBattery
            )
        case .storage:
            MetricCard(
                title: kind.title,
                value: health.storage.formattedUsedSpace,
                subtitle: "of \(health.storage.formattedTotalSpace)",
                percentage: health.storage.usagePercentage,
                color: health.storage.isLowStorage ? .red : .blue,
                icon: kind.systemImage,
                isAlert: health.storage.isLowStorage
            )
        case .network:
            MetricCard(
                title: kind.title,
                value: health.network.status.isConnected
                    ? "\(String(format: "%.1f", health.network.downloadSpeed)) Mbps"
                    : health.network.status.description,
                subtitle: networkSubtitle(for: health.network),
                color: networkColor(for: health.network),
                icon: networkIcon(for: health.network),
                isAlert: !health.network.status.isConnected || health.network.isSlowConnection,
                showCellularIndicator: health.network.connectionType == .cellular
            )
        case .available:
            let isLow = health.storage.availableSpace < 5 * 1024 * 1024 * 1024
            MetricCard(
                title: kind.title,
                value: health.storage.formattedAvailableSpace,
                subtitle: DashboardViewLabels.MetricCard.freeSpace,
                color: isLow ? .red : .green,
                icon: kind.systemImage,
                isAlert: isLow
            )
        }
    }

    private func batterySubtitle(for battery: BatteryMetrics) -> String {
        if battery.isCharging { return DashboardViewLabels.MetricCard.charging }
        if battery.isLowPowerMode { return DashboardViewLabels.MetricCard.lowPowerMode }
        return battery.health.description
    }

    private func batteryColor(for battery: BatteryMetrics) -> Color {
        if battery.isCharging { return .green }
        if battery.isLowBattery { return .red }
        if battery.level < 0.5 { return .orange }
        return .blue
    }

    private func batteryIcon(for battery: BatteryMetrics) -> String {
        if battery.isCharging { return DashboardViewLabels.Icon.battery_100_bolt }
        if battery.isLowBattery { return DashboardViewLabels.Icon.battery_25 }
        if battery.level < 0.5 { return DashboardViewLabels.Icon.battery_50 }
        return DashboardViewLabels.Icon.battery_75
    }

    private func networkIcon(for network: NetworkMetrics) -> String {
        switch network.status {
        case .wifiConnected: return DashboardViewLabels.Icon.wifi_fill
        case .cellularConnected: return DashboardViewLabels.Icon.antenna_radiowaves_left_and_right_circle_fill
        case .ethernetConnected: return DashboardViewLabels.Icon.network
        case .connected, .restored: return DashboardViewLabels.Icon.checkmark_circle
        case .disconnected, .notFound: return DashboardViewLabels.Icon.wifi_slash
        case .unknown: return DashboardViewLabels.Icon.exclamationmark_triangle
        }
    }

    private func networkSubtitle(for network: NetworkMetrics) -> String {
        guard network.status.isConnected else {
            return DashboardViewLabels.MetricCard.noInternetConnection
        }
        switch network.connectionType {
        case .wifi: return DashboardViewLabels.MetricCard.wifiConnected
        case .cellular: return "📱 \(DashboardViewLabels.MetricCard.usingCellularData)"
        case .ethernet: return DashboardViewLabels.MetricCard.ethernetConnected
        case .none: return DashboardViewLabels.MetricCard.noInternetConnection
        }
    }

    private func networkColor(for network: NetworkMetrics) -> Color {
        if !network.status.isConnected { return .red }
        if network.isSlowConnection { return .orange }
        switch network.status {
        case .wifiConnected, .ethernetConnected, .connected, .restored: return .green
        case .cellularConnected: return .blue
        case .disconnected, .notFound, .unknown: return .red
        }
    }
}
