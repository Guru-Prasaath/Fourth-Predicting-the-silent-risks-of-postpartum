//
//  FourthApp.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

@main
struct FourthApp: App {
    // These states control the flow of the entire app
    @State private var isShowingSplash = true
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                if isShowingSplash {
                    SplashView(isShowingSplash: $isShowingSplash)
                } else if !hasSeenOnboarding {
                    OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
                } else if !isLoggedIn {
                    LoginView(isLoggedIn: $isLoggedIn)
                } else {
                    // This is the main health dashboard with the new Tab Navigation!
                    MainTabView()
                }
            }
            // Premium smooth transitions between app states
            .animation(.easeInOut(duration: 0.5), value: isShowingSplash)
            .animation(.easeInOut, value: hasSeenOnboarding)
            .animation(.easeInOut, value: isLoggedIn)
        }
    }
}
