//
//  WelcomeView.swift
//  Self Analytics
//
//  Created by Cursor on 4/23/26.
//

import SwiftUI

struct WelcomeView: View {
    var onGetStarted: () -> Void
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                VStack(spacing: 10) {
                    Image(systemName: WelcomeViewLabels.icon)
                        .font(.system(size: 44))
                        .foregroundStyle(.tint)
                        .accessibilityHidden(true)
                    
                    Text(WelcomeViewLabels.title)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    
                    Text(WelcomeViewLabels.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 8)
                
                Spacer()
                
                Button(WelcomeViewLabels.getStarted) {
                    onGetStarted()
                }
                .buttonStyle(.borderedProminent)
                .fontWeight(.semibold)
            }
            .padding(24)
            .navigationTitle(WelcomeViewLabels.navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(WelcomeViewLabels.close) { onGetStarted() }
                }
            }
        }
    }
}

#Preview {
    WelcomeView { }
}

