import SwiftUI

struct MainTabView: View {
    let deepLavender = Color(red: 0.55, green: 0.52, blue: 0.75)
    
    var body: some View {
        TabView {
            // TAB 1: JOURNAL (Corrected Icon)
            ContentView()
                .tabItem {
                    // Using "pencil.and.list.clipboard" or "mic.fill" for maximum compatibility
                    Image(systemName: "pencil.and.list.clipboard")
                    Text("Journal")
                }
            
            // TAB 2: NOURISHMENT
            NourishmentView()
                .tabItem {
                    Image(systemName: "leaf.fill")
                    Text("Nourishment")
                }
            
            // TAB 3: VITALS
            HealthVitalsView()
                .tabItem {
                    Image(systemName: "heart.text.square.fill")
                    Text("Vitals")
                }
            
            // TAB 4: INSIGHTS
            InsightsView()
                .tabItem {
                    Image(systemName: "sparkles.rectangle.stack.fill")
                    Text("Insights")
                }
        }
        .accentColor(deepLavender)
    }
}
