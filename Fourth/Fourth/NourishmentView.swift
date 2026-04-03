import SwiftUI

struct NourishmentView: View {
    @State private var mealQuality: String = "balanced"
    @State private var waterCups: Int = 4
    
    // Shared Palette
    let naturalGreen = Color(red: 0.35, green: 0.65, blue: 0.50)
    let deepLavender = Color(red: 0.55, green: 0.52, blue: 0.75)
    
    var body: some View {
        ZStack {
            // 1. CONSISTENT BACKGROUND
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.96, green: 0.95, blue: 0.98),
                    Color(red: 0.98, green: 0.97, blue: 0.95)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Nourish your body,")
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundColor(.secondary)
                    Text("Daily Fuel")
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                }
                .padding()
                .padding(.top, 10)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        
                        // 2. MEAL QUALITY CARD (Upgraded)
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                Label("Last Meal", systemImage: "fork.knife.circle.fill")
                                    .font(.system(.headline, design: .rounded))
                                    .foregroundColor(deepLavender)
                                Spacer()
                            }
                            
                            HStack(spacing: 12) {
                                MealOption(title: "Skipped", icon: "circle.slash", color: .gray, isSelected: mealQuality == "skipped") { mealQuality = "skipped" }
                                MealOption(title: "Light", icon: "leaf.fill", color: .orange, isSelected: mealQuality == "light") { mealQuality = "light" }
                                MealOption(title: "Balanced", icon: "checkmark.seal.fill", color: naturalGreen, isSelected: mealQuality == "balanced") { mealQuality = "balanced" }
                            }
                        }
                        .padding(20)
                        .background(.ultraThinMaterial)
                        .cornerRadius(28)
                        .overlay(RoundedRectangle(cornerRadius: 28).stroke(Color.white.opacity(0.5), lineWidth: 1))
                        
                        // 3. HYDRATION CARD (Interactive & Visual)
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                Label("Hydration", systemImage: "drop.circle.fill")
                                    .font(.system(.headline, design: .rounded))
                                    .foregroundColor(.blue)
                                Spacer()
                                Text("\(waterCups) / 8 Cups")
                                    .font(.system(.subheadline, design: .rounded))
                                    .foregroundColor(.secondary)
                            }
                            
                            HStack(spacing: 14) {
                                ForEach(1...8, id: \.self) { i in
                                    Image(systemName: i <= waterCups ? "drop.fill" : "drop")
                                        .font(.system(size: 26))
                                        .foregroundColor(i <= waterCups ? .blue : .blue.opacity(0.2))
                                        .scaleEffect(i <= waterCups ? 1.1 : 1.0)
                                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: waterCups)
                                        .onTapGesture { waterCups = i }
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .padding(24)
                        .background(.ultraThinMaterial)
                        .cornerRadius(28)
                        .overlay(RoundedRectangle(cornerRadius: 28).stroke(Color.white.opacity(0.5), lineWidth: 1))
                        
                        // 4. VOICE NOTE / PHOTO (The "Action" Area)
                        VStack(spacing: 16) {
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "mic.fill")
                                    Text("Add Voice Food Note")
                                        .font(.system(.headline, design: .rounded))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                                .padding()
                                .background(Color.white.opacity(0.6))
                                .cornerRadius(18)
                                .foregroundColor(deepLavender)
                            }
                            
                            Button(action: {}) {
                                HStack {
                                    Image(systemName: "camera.fill")
                                    Text("Snap a Meal Photo")
                                        .font(.system(.headline, design: .rounded))
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                                .padding()
                                .background(Color.white.opacity(0.6))
                                .cornerRadius(18)
                                .foregroundColor(deepLavender)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
    }
}

// Upgraded Meal Option Button
struct MealOption: View {
    let title: String
    let icon: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .bold))
                Text(title)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(isSelected ? color.opacity(0.15) : Color.white.opacity(0.3))
            .foregroundColor(isSelected ? color : .primary.opacity(0.5))
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(isSelected ? color.opacity(0.5) : Color.clear, lineWidth: 2)
            )
        }
        .animation(.snappy, value: isSelected)
    }
}

#Preview {
    NourishmentView()
}
