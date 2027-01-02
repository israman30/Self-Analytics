//
//  NotificationPermissionPromptView.swift
//  Self Analytics
//
//  Created by Cursor on 4/22/26.
//

import SwiftUI
import UIKit

/// In-app notification opt-in screen.
///
/// This view provides context **before** triggering the system permission prompt, and offers a recovery path
/// (deep link to iOS Settings) if the user previously denied authorization.
///
/// - `isPresented`: controls modal presentation.
/// - `notificationsEnabled`: mirrors the in-app preference; turning this off also cancels scheduling.
struct NotificationPermissionPromptView: View {
    @Binding var isPresented: Bool
    @Binding var notificationsEnabled: Bool
    
    @Environment(\.openURL) private var openURL
    @State private var isRequesting = false
    @State private var authorizationDenied = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                VStack(spacing: 10) {
                    Image(systemName: NotificationPermissionPromptViewLabels.Icon.bell_badge_fill)
                        .font(.system(size: 44))
                        .foregroundStyle(.tint)
                        .accessibilityHidden(true)
                    
                    Text(NotificationPermissionPromptViewLabels.enableNotifications)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(NotificationPermissionPromptViewLabels.notificationDescription)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 8)
                
                if authorizationDenied {
                    VStack(spacing: 8) {
                        Text(NotificationPermissionPromptViewLabels.notificationsDisabled)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text(NotificationPermissionPromptViewLabels.openSettingsInstructions)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        
                        Button(NotificationPermissionPromptViewLabels.openSettingsButton) {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                openURL(url)
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                    .padding(.top, 4)
                }
                
                Spacer()
                
                VStack(spacing: 10) {
                    Button {
                        requestPermission()
                    } label: {
                        HStack(spacing: 10) {
                            if isRequesting {
                                ProgressView()
                            }
                            Text(isRequesting ? NotificationPermissionPromptViewLabels.requesting : NotificationPermissionPromptViewLabels.enableNotifications)
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(isRequesting)
                    
                    Button(NotificationPermissionPromptViewLabels.notNow) {
                        notificationsEnabled = false
                        ProactiveNotificationService.shared.handleUserDisabledNotifications()
                        isPresented = false
                    }
                    .buttonStyle(.bordered)
                    .disabled(isRequesting)
                }
            }
            .padding(24)
            .navigationTitle(NotificationPermissionPromptViewLabels.notificationsTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(NotificationPermissionPromptViewLabels.close) { isPresented = false }
                        .disabled(isRequesting)
                }
            }
        }
    }
    
    private func requestPermission() {
        authorizationDenied = false
        isRequesting = true
        Task {
            // Permission prompts must be user-initiated. The service also refreshes background/weekly scheduling.
            let granted = await ProactiveNotificationService.shared.handleUserEnabledNotifications()
            await MainActor.run {
                isRequesting = false
                if granted {
                    isPresented = false
                } else {
                    authorizationDenied = true
                }
            }
        }
    }
}

#Preview {
    NotificationPermissionPromptView(
        isPresented: .constant(true),
        notificationsEnabled: .constant(true)
    )
}

