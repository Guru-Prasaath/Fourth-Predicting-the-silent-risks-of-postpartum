//
//  HealthVitalsView.swift
//  Fourth
//
//  Created by user@5 on 03/04/26.
//

import SwiftUI

struct HealthVitalsView: View {
    @State private var heartRate: Double = 72
    @State private var bloodPressureSys: Double = 120
    @State private var bloodPressureDia: Double = 80
    
    let deepLavender = Color(red: 0.55, green: 0.52, blue: 0.75)

    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(red: 0.96, green: 0.95, blue: 0.98), Color(red: 0.98, green: 0.97, blue: 0.95)]), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 25) {
                Text("Health Vitals")
                    .font(.system(.largeTitle, design: .rounded)).bold()
                    .padding(.horizontal)

                VStack(spacing: 30) {
                    VitalSlider(label: "Heart Rate", value: $heartRate, range: 40...150, unit: "BPM", icon: "heart.fill", color: .red)
                    VitalSlider(label: "Systolic BP", value: $bloodPressureSys, range: 90...180, unit: "mmHg", icon: "arrow.up.circle.fill", color: deepLavender)
                    VitalSlider(label: "Diastolic BP", value: $bloodPressureDia, range: 60...110, unit: "mmHg", icon: "arrow.down.circle.fill", color: .blue)
                    
                    Button(action: {}) {
                        Text("Sync Apple Watch Data")
                            .font(.headline).foregroundColor(.white).frame(maxWidth: .infinity).padding().background(deepLavender).cornerRadius(15)
                    }
                    .padding(.top, 20)
                }
                .padding().background(.ultraThinMaterial).cornerRadius(25).padding(.horizontal)
                
                Spacer()
            }
        }
    }
}

struct VitalSlider: View {
    let label: String; @Binding var value: Double; let range: ClosedRange<Double>; let unit: String; let icon: String; let color: Color
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Image(systemName: icon).foregroundColor(color)
                Text(label).font(.headline)
                Spacer()
                Text("\(Int(value))").font(.title3).bold() + Text(" \(unit)").font(.caption).foregroundColor(.secondary)
            }
            Slider(value: $value, in: range).accentColor(color)
        }
    }
}

// Placeholder for the last tab
struct InsightsView: View {
    var body: some View {
        Text("AI Weekly Insights Coming Soon").font(.headline).foregroundColor(.secondary)
    }
}
