//
//  SplashView.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

struct SplashView: View {
    @Binding var isShowingSplash: Bool
    @State private var opacity = 0.0
    @State private var scale = 0.8
    
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground).ignoresSafeArea()
            
            VStack(spacing: 20) {
                // You can replace this with an actual logo image later
                ZStack {
                    Circle()
                        .fill(Color(red: 0.85, green: 0.82, blue: 0.95)) // Lavender
                        .frame(width: 120, height: 120)
                    
                    Image(systemName: "heart.text.square.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.white)
                }
                .scaleEffect(scale)
                
                Text("Fourth")
                    .font(.system(size: 40, weight: .bold, design: .serif))
                    .foregroundColor(.primary)
                
                Text("The care you deserve.")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.easeIn(duration: 1.2)) {
                self.opacity = 1.0
                self.scale = 1.0
            }
            // Dismiss splash after 2.5 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                withAnimation {
                    self.isShowingSplash = false
                }
            }
        }
    }
}
