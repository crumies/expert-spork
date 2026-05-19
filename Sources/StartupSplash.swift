import SwiftUI

struct StartupSplash: View {
    @State private var scale = 0.84
    @State private var glow = false
    @State private var particles = false

    var body: some View {
        ZStack {
            AppBackground()

            ForEach(0..<16, id: \.self) { i in
                Circle()
                    .fill(.cyan.opacity(0.18))
                    .frame(width: CGFloat(4 + (i % 4)))
                    .offset(x: particles ? CGFloat((i * 37) % 260 - 130) : 0,
                            y: particles ? CGFloat((i * 53) % 360 - 180) : 0)
                    .blur(radius: 1)
                    .animation(.easeInOut(duration: Double(1.6 + Double(i) * 0.03)).repeatForever(autoreverses: true), value: particles)
            }

            Circle()
                .fill(.cyan.opacity(glow ? 0.23 : 0.08))
                .blur(radius: 80)
                .frame(width: glow ? 390 : 220)

            VStack(spacing: 18) {
                AptumLogoImage()
                    .frame(width: 275, height: 95)
                    .scaleEffect(scale)
                    .shadow(color: .cyan.opacity(glow ? 0.48 : 0.15), radius: glow ? 30 : 10)

                Text("Always Progressing Toward Ultimate Mobility")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.cyan.opacity(0.9))
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.2)) { scale = 1.0 }
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) { glow = true }
            particles = true
        }
    }
}
