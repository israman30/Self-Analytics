//
//  DataStorageView.swift
//  Self Analytics
//
//  Created by Israel Manzo on 3/26/25.
//

import SwiftUI

/// Storage drill-down sheet presented from the dashboard.
///
/// This view depends on an existing `DeviceMetricsService` so it can display the same snapshot the dashboard is
/// showing (and avoids collecting metrics twice).
struct DataStorageView: View {
    @ObservedObject var metricsService: DeviceMetricsService
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let health = metricsService.currentHealth {
                        VStack(spacing: 12) {
                            MetricCard(
                                title: DashboardViewLabels.MetricCard.storage,
                                value: health.storage.formattedUsedSpace,
                                subtitle: "of \(health.storage.formattedTotalSpace)",
                                percentage: health.storage.usagePercentage,
                                color: health.storage.isLowStorage ? .red : .blue,
                                icon: DashboardViewLabels.Icon.externaldrive_fill,
                                isAlert: health.storage.isLowStorage
                            )
                            MetricCard(
                                title: DashboardViewLabels.MetricCard.available,
                                value: health.storage.formattedAvailableSpace,
                                subtitle: DashboardViewLabels.MetricCard.freeSpace,
                                color: health.storage.availableSpace < 5 * 1024 * 1024 * 1024 ? .red : .green,
                                icon: DashboardViewLabels.Icon.externaldrive,
                                isAlert: health.storage.availableSpace < 5 * 1024 * 1024 * 1024
                            )
                        }
                        .padding(.horizontal)
                        
                        StorageDetailSection(health: health)
                            .padding(.horizontal)
                    } else {
                        LoadingMetrics()
                    }
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle(DashboardViewLabels.dataStorage)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(SpeedTestViewLabels.done) {
                        dismiss()
                    }
                    .accessibilityLabel(SpeedTestViewLabels.done)
                }
            }
            .presentationDetents([.medium, .large])
        }
    }
}

#Preview {
    DataStorageView(metricsService: DeviceMetricsService())
}

struct LoadingMetrics: View {
    var body: some View {
        VStack(spacing: 10) {
            ProgressView()
            Text(DashboardViewLabels.loadingMetrics)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(32)
    }
}

struct StorageDetailSection: View {
    var health: DeviceHealth
    var body: some View {
        VStack(spacing: 12) {
            GroupBox {
                VStack(alignment: .leading, spacing: 10) {
                    Label {
                        Text("\(DashboardViewLabels.updated) \(health.timestamp, style: .relative)")
                    } icon: {
                        Image(systemName: DashboardViewLabels.Icon.clock)
                            .accessibilityHidden(true)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    
                    Divider()
                    StorageMetricRow(title: DashboardViewLabels.MetricDetail.used, value: health.storage.formattedUsedSpace)
                    StorageMetricRow(title: DashboardViewLabels.MetricDetail.available, value: health.storage.formattedAvailableSpace)
                    StorageMetricRow(title: DashboardViewLabels.MetricDetail.total, value: health.storage.formattedTotalSpace)
                }
            }
        }
        .accessibilityElement(children: .contain)
    }
}

struct StorageMetricRow: View {
    var title: String
    var value: String
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
        }
    }
}
