//
//  EmergencyView.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

struct EmergencyView: View {
    @Binding var isShowing: Bool
    @State private var isAlertSent = false
    
    var body: some View {
        ZStack {
            // A severe, urgent red background
            Color(red: 0.8, green: 0.1, blue: 0.1).ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                    .padding(.top, 40)
                
                Text("CRITICAL ALERT")
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .foregroundColor(.white)
                
                Text("High risk of Postpartum Preeclampsia detected based on your symptoms and vision test.")
                    .font(.title3)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                
                VStack(alignment: .leading, spacing: 15) {
                    ActionRow(icon: "phone.fill", text: isAlertSent ? "Doctor Notified" : "Notifying Doctor...", isActive: isAlertSent)
                    ActionRow(icon: "message.fill", text: isAlertSent ? "Emergency Contact Alerted" : "Alerting Emergency Contact...", isActive: isAlertSent)
                    ActionRow(icon: "car.fill", text: "DO NOT DRIVE YOURSELF", isActive: true)
                }
                .padding()
                .background(Color.black.opacity(0.3))
                .cornerRadius(15)
                .padding(.horizontal, 20)
                
                Spacer()
                
                // An override button just for your demo purposes
                Button(action: {
                    isShowing = false
                }) {
                    Text("Dismiss (Demo Only)")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(10)
                }
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            // Simulate the agentic action taking 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    self.isAlertSent = true
                }
            }
        }
    }
}

struct ActionRow: View {
    var icon: String
    var text: String
    var isActive: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(isActive ? .green : .orange)
                .frame(width: 30)
            Text(text)
                .foregroundColor(.white)
                .fontWeight(isActive ? .bold : .regular)
            Spacer()
            if isActive {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            } else {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .orange))
            }
        }
    }
}
