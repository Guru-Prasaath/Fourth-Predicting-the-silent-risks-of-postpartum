import SwiftUI

// 1. Data Models
struct JournalEntry: Identifiable {
    let id = UUID()
    let date: Date
    let transcript: String
    let aiResponse: String
    let riskLevel: String
}

struct AIDecision: Codable {
    let ppe_risk_level: String
    let headache_detected: Bool
    let trigger_vision_test: Bool
    let ai_response_to_mother: String
}

struct ContentView: View {
    @StateObject private var speechManager = SpeechManager()
    @State private var isAnalyzing = false
    
    // UI Triggers
    @State private var showVisionTest = false
    @State private var aiFeedback = ""
    
    // Pre-loaded Demo Data
    @State private var journalEntries: [JournalEntry] = [
        JournalEntry(date: Date().addingTimeInterval(-86400), transcript: "I just feel sad all the time and I don't know why. I'm also really tired.", aiResponse: "I hear you, and it's normal to feel overwhelmed. But your emotional markers are persistent. I have gently updated your PPD risk score to Moderate.", riskLevel: "MODERATE")
    ]
    
    // The "Natural" Color Palette
    let naturalGreen = Color(red: 0.35, green: 0.65, blue: 0.50) // A softer, organic sage/emerald
    let deepLavender = Color(red: 0.55, green: 0.52, blue: 0.75)
    let warningCoral = Color(red: 0.9, green: 0.45, blue: 0.45)
    
    var body: some View {
        ZStack {
            // 1. ORGANIC BACKGROUND: A soft, breathing gradient instead of a flat color
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.96, green: 0.95, blue: 0.98), // Very soft lavender white
                    Color(red: 0.98, green: 0.97, blue: 0.95)  // Very soft peach white
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // Sleek Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Good Evening,")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundColor(.secondary)
                        Text("Fourth Trimester")
                            .font(.system(.largeTitle, design: .rounded))
                            .fontWeight(.bold)
                    }
                    Spacer()
                    Image(systemName: "person.crop.circle.badge.moon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                        .foregroundColor(deepLavender)
                        .symbolRenderingMode(.multicolor) // Premium Apple icon styling
                }
                .padding()
                .padding(.top, 10)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        
                        // 2. GLASSMORPHISM INPUT CARD
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                // Glowing icon effect
                                ZStack {
                                    Circle().fill(deepLavender.opacity(0.2)).frame(width: 36, height: 36)
                                    Image(systemName: "leaf.fill")
                                        .foregroundColor(deepLavender)
                                        .font(.system(size: 16, weight: .semibold))
                                }
                                Text("New Voice Journal")
                                    .font(.system(.headline, design: .rounded))
                                Spacer()
                            }
                            
                            Text("Speak your mind. Mention any physical symptoms or emotional shifts.")
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundColor(.secondary)
                            
                            // Frosted Glass Text Box
                            ZStack(alignment: .topLeading) {
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(Color.white.opacity(0.6)) // Semi-transparent white
                                    .frame(minHeight: 110)
                                    // Subtle inner shadow for depth
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                                            .stroke(Color.white, lineWidth: 1.5)
                                    )
                                
                                Text(speechManager.transcript.isEmpty ? "Tap the mic and rest your eyes..." : speechManager.transcript)
                                    .font(.system(.body, design: .rounded))
                                    .padding()
                                    .foregroundColor(speechManager.transcript.isEmpty ? .gray : .primary)
                                    .lineSpacing(4)
                            }
                            
                            // Glowing Mic Button
                            HStack {
                                Spacer()
                                Button(action: {
                                    if speechManager.isRecording {
                                        speechManager.stopRecording()
                                    } else {
                                        aiFeedback = ""
                                        speechManager.startRecording()
                                    }
                                }) {
                                    ZStack {
                                        // Outer glow ring
                                        if speechManager.isRecording {
                                            Circle()
                                                .stroke(warningCoral.opacity(0.4), lineWidth: 4)
                                                .frame(width: 85, height: 85)
                                                .scaleEffect(1.1)
                                        }
                                        
                                        Circle()
                                            .fill(speechManager.isRecording ? warningCoral : deepLavender.opacity(0.15))
                                            .frame(width: 70, height: 70)
                                            // Soft 3D shadow
                                            .shadow(color: speechManager.isRecording ? warningCoral.opacity(0.4) : deepLavender.opacity(0.2), radius: 10, x: 0, y: 5)
                                        
                                        Image(systemName: speechManager.isRecording ? "waveform" : "mic.fill")
                                            .foregroundColor(speechManager.isRecording ? .white : deepLavender)
                                            .font(.title2)
                                    }
                                    .scaleEffect(speechManager.isRecording ? 1.05 : 1.0)
                                    .animation(speechManager.isRecording ? Animation.easeInOut(duration: 1.2).repeatForever(autoreverses: true) : .default, value: speechManager.isRecording)
                                }
                                Spacer()
                            }
                            
                            // Save & Triage Button (Shows instantly when text exists!)
                            if !speechManager.transcript.isEmpty {
                                Button(action: {
                                    sendToAIAgent()
                                }) {
                                    HStack {
                                        Spacer()
                                        if isAnalyzing {
                                            ProgressView().progressViewStyle(CircularProgressViewStyle(tint: .white))
                                        } else {
                                            Text("Save & Analyze")
                                                .font(.system(.headline, design: .rounded))
                                        }
                                        Spacer()
                                    }
                                    .padding()
                                    .background(naturalGreen)
                                    .foregroundColor(.white)
                                    .cornerRadius(16)
                                    .shadow(color: naturalGreen.opacity(0.3), radius: 8, x: 0, y: 4)
                                }
                                .padding(.horizontal, 10)
                                // Smooth pop-in animation
                                .transition(.opacity.combined(with: .scale(scale: 0.95)))
                            }
                        }
                        .padding(20)
                        // THE GLASSMORPHISM MAGIC
                        .background(.ultraThinMaterial)
                        .cornerRadius(28)
                        .shadow(color: Color.black.opacity(0.04), radius: 20, x: 0, y: 10)
                        // Crisp white border to enhance the glass effect
                        .overlay(
                            RoundedRectangle(cornerRadius: 28, style: .continuous)
                                .stroke(Color.white.opacity(0.8), lineWidth: 1)
                        )
                        
                        
                        // 3. THE JOURNAL FEED
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Your Journey")
                                .font(.system(.title3, design: .rounded))
                                .fontWeight(.bold)
                                .padding(.leading, 5)
                            
                            ForEach(journalEntries.reversed()) { entry in
                                JournalCard(entry: entry, deepLavender: deepLavender, warningCoral: warningCoral)
                            }
                        }
                        
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .fullScreenCover(isPresented: $showVisionTest) {
            VisionTestView(isShowing: $showVisionTest)
        }
    }
    
    // Networking Logic (Unchanged, functioning perfectly)
    func sendToAIAgent() {
        guard !speechManager.transcript.isEmpty else { return }
        isAnalyzing = true
        aiFeedback = ""
        
        let url = URL(string: "http://127.0.0.1:8000/analyze")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let transcriptToSave = speechManager.transcript
        let body: [String: String] = ["transcript": transcriptToSave]
        request.httpBody = try? JSONEncoder().encode(body)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.isAnalyzing = false
                
                guard let data = data, error == nil else { return }
                
                do {
                    let decision = try JSONDecoder().decode(AIDecision.self, from: data)
                    withAnimation { self.aiFeedback = decision.ai_response_to_mother }
                    
                    let newEntry = JournalEntry(
                        date: Date(),
                        transcript: transcriptToSave,
                        aiResponse: decision.ai_response_to_mother,
                        riskLevel: decision.ppe_risk_level
                    )
                    
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                        self.journalEntries.append(newEntry)
                        self.speechManager.transcript = ""
                    }
                    
                    if decision.trigger_vision_test {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            withAnimation { self.showVisionTest = true }
                        }
                    }
                } catch { print("Decode Error: \(error)") }
            }
        }.resume()
    }
}

// Sub-view: Upgraded Natural Journal Card
struct JournalCard: View {
    var entry: JournalEntry
    var deepLavender: Color
    var warningCoral: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.system(.caption, design: .rounded))
                        .foregroundColor(.secondary)
                        .textCase(.uppercase)
                    Text(entry.date.formatted(date: .omitted, time: .shortened))
                        .font(.system(.title3, design: .rounded))
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                }
                Spacer()
                
                if entry.riskLevel == "CRITICAL" {
                    Text("CRITICAL FLAG")
                        .font(.system(.caption, design: .rounded)).bold()
                        .padding(.horizontal, 10).padding(.vertical, 6)
                        .background(warningCoral.opacity(0.15))
                        .foregroundColor(warningCoral)
                        .cornerRadius(10)
                } else if entry.riskLevel == "MODERATE" {
                    Text("MONITORING")
                        .font(.system(.caption, design: .rounded)).bold()
                        .padding(.horizontal, 10).padding(.vertical, 6)
                        .background(deepLavender.opacity(0.15))
                        .foregroundColor(deepLavender)
                        .cornerRadius(10)
                }
            }
            
            Text("\"\(entry.transcript)\"")
                .font(.system(.body, design: .rounded))
                .foregroundColor(Color.primary.opacity(0.8))
                .lineSpacing(4)
            
            Divider().opacity(0.5)
            
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "sparkles")
                    .foregroundColor(deepLavender)
                    .padding(.top, 2)
                Text(entry.aiResponse)
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundColor(.secondary)
                    .lineSpacing(3)
            }
        }
        .padding(20)
        // Natural glass effect for the feed cards too
        .background(Color.white.opacity(0.7))
        .cornerRadius(24)
        .shadow(color: Color.black.opacity(0.02), radius: 10, x: 0, y: 5)
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white, lineWidth: 2)
        )
    }
}

#Preview {
    ContentView()
}
