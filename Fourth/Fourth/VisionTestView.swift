import SwiftUI

struct VisionTestView: View {
    @Binding var isShowing: Bool
    @State private var phase = 0 // 0: Start, 1: Flashing Dots, 2: Question
    
    // NEW: Variable to trigger the red emergency lockdown
    @State private var showEmergency = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                if phase == 0 {
                    Text("Neurological Quick-Check")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    Text("Look at the center of the screen.")
                        .foregroundColor(.gray)
                        .padding(.top, 5)
                    
                    Button("Start Test") {
                        startFlashing()
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.top, 30)
                }
                else if phase == 1 {
                    // The 3 dots (simulating a scotomata check)
                    HStack(spacing: 40) {
                        Circle().fill(Color.white.opacity(0.8)).frame(width: 15, height: 15)
                        Circle().fill(Color.white.opacity(0.8)).frame(width: 15, height: 15)
                        Circle().fill(Color.white.opacity(0.8)).frame(width: 15, height: 15)
                    }
                }
                else if phase == 2 {
                    Text("How many dots did you see?")
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding(.bottom, 30)
                    
                    VStack(spacing: 15) {
                        TestButton(text: "I saw 3 clearly", color: .green) { finishTest(passed: true) }
                        TestButton(text: "I saw spots / It was blurry", color: .red) { finishTest(passed: false) }
                        TestButton(text: "I'm not sure", color: .orange) { finishTest(passed: false) }
                    }
                }
            }
        }
        // NEW: Triggers the emergency screen if she fails the test
        .fullScreenCover(isPresented: $showEmergency) {
            EmergencyView(isShowing: $showEmergency)
        }
    }
    
    func startFlashing() {
        phase = 1
        // Show dots for exactly 2 seconds, then switch to the question
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            phase = 2
        }
    }
    
    func finishTest(passed: Bool) {
        if !passed {
            print("🚨 CRITICAL ALERT: Possible Preeclampsia Vision Symptom logged.")
            // If she fails, open the Emergency View!
            showEmergency = true
        } else {
            // If she passed, just close the vision test normally
            isShowing = false
        }
    }
}

struct TestButton: View {
    var text: String
    var color: Color
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: 250)
                .padding()
                .background(color.opacity(0.8))
                .cornerRadius(12)
        }
    }
}
