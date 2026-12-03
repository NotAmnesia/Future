import SwiftUI

struct ContentView: View {
    @State private var showWelcome = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.04, blue: 0.04),
                    Color(red: 0.10, green: 0.10, blue: 0.18),
                    Color(red: 0.09, green: 0.13, blue: 0.24)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Stars
            StarsView()
            
            VStack(spacing: 24) {
                Spacer()
                
                // Title
                Text("FUTURE")
                    .font(.system(size: 48, weight: .ultraLight, design: .default))
                    .tracking(12)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color(red: 0.0, green: 0.83, blue: 1.0),
                                Color(red: 0.48, green: 0.17, blue: 0.75),
                                Color(red: 1.0, green: 0.0, blue: 0.43)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: Color(red: 0.0, green: 0.83, blue: 1.0).opacity(0.5), radius: 20)
                
                // Tagline
                Text("IPA APP")
                    .font(.system(size: 14, weight: .medium))
                    .tracking(6)
                    .foregroundColor(.white.opacity(0.6))
                
                Spacer()
                
                // Enter button
                Button(action: {
                    showWelcome = true
                }) {
                    Text("ENTER")
                        .font(.system(size: 16, weight: .semibold))
                        .tracking(4)
                        .foregroundColor(Color(red: 0.0, green: 0.83, blue: 1.0))
                        .padding(.horizontal, 40)
                        .padding(.vertical, 16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(Color(red: 0.0, green: 0.83, blue: 1.0), lineWidth: 2)
                        )
                }
                .buttonStyle(ScaleButtonStyle())
                
                Spacer()
                    .frame(height: 60)
                
                Text("v0.1.0")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.3))
                    .padding(.bottom, 30)
            }
        }
        .alert("Welcome to Future", isPresented: $showWelcome) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This is the start screen of your IPA app.\nTell me what features you want next!")
        }
    }
}

// MARK: - Stars
struct StarsView: View {
    let stars = (0..<80).map { _ in
        Star(
            x: CGFloat.random(in: 0...1),
            y: CGFloat.random(in: 0...1),
            size: CGFloat.random(in: 1...3),
            opacity: Double.random(in: 0.3...1.0)
        )
    }
    
    var body: some View {
        GeometryReader { geo in
            ForEach(stars) { star in
                Circle()
                    .fill(Color.white)
                    .frame(width: star.size, height: star.size)
                    .opacity(star.opacity)
                    .position(
                        x: star.x * geo.size.width,
                        y: star.y * geo.size.height
                    )
            }
        }
        .ignoresSafeArea()
    }
}

struct Star: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let size: CGFloat
    let opacity: Double
}

// MARK: - Button style
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}
