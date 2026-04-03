//
//  OnboardingView.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    let sageGreen = Color(red: 0.55, green: 0.75, blue: 0.65)
    
    var body: some View {
        VStack {
            TabView {
                OnboardingPage(
                    imageName: "moon.stars.fill",
                    title: "The 4th Trimester",
                    description: "Childbirth isn't the finish line. Fourth is your intelligent companion for the critical 6 weeks of postpartum recovery."
                )
                
                OnboardingPage(
                    imageName: "waveform.circle.fill",
                    title: "Frictionless Triage",
                    description: "Too tired to type? Just speak. Our AI understands your symptoms and emotion, detecting risks like Preeclampsia silently."
                )
                
                OnboardingPage(
                    imageName: "shield.checkerboard",
                    title: "Agentic Safety Net",
                    description: "If an emergency arises, Fourth autonomously alerts your support system and doctor. You are never alone."
                )
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
            
            Button(action: {
                hasSeenOnboarding = true
            }) {
                Text("Get Started")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(sageGreen)
                    .cornerRadius(15)
                    .padding(.horizontal, 30)
            }
            .padding(.bottom, 50)
        }
        .background(Color(UIColor.systemBackground).ignoresSafeArea())
    }
}

// Reusable UI for each page
struct OnboardingPage: View {
    var imageName: String
    var title: String
    var description: String
    let lavender = Color(red: 0.85, green: 0.82, blue: 0.95)
    
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(lavender)
                .padding(.bottom, 20)
            
            Text(title)
                .font(.title)
                .fontWeight(.bold)
            
            Text(description)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
}
