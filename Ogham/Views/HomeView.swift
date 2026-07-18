import SwiftUI

struct HomeView: View {
    var onStart: () -> Void
    @State private var glow = false

    var body: some View {
        ZStack {
            GroveBackground()
            VStack(spacing: 26) {
                Spacer()

                // A tall standing stone carved with "OGHAM" running upward.
                ZStack {
                    StoneSlab()
                        .fill(LinearGradient(colors: [Celtic.stone, Celtic.stoneLo],
                                             startPoint: .top, endPoint: .bottom))
                        .overlay(StoneSlab().stroke(Celtic.bronze.opacity(0.4), lineWidth: 1.5))
                        .frame(width: 150, height: 320)
                        .shadow(color: .black.opacity(0.5), radius: 16, y: 10)

                    Text("OGHAM")
                        .font(OghamFont.of(size: 46))
                        .foregroundStyle(Celtic.bronzeHi)
                        .rotationEffect(.degrees(-90))
                        .fixedSize()
                        .shadow(color: Celtic.moss.opacity(glow ? 0.6 : 0.2), radius: glow ? 14 : 5)
                }

                VStack(spacing: 6) {
                    Text("オガム").font(.largeTitle.bold()).foregroundStyle(Celtic.mist)
                    Text("ケルト樹木文字").font(.subheadline).foregroundStyle(Celtic.moss)
                    Text("The Celtic Tree Alphabet").font(.caption).foregroundStyle(Celtic.mist.opacity(0.6))
                }

                Spacer()

                Button(action: onStart) {
                    Text("石に刻む  ·  Inscribe")
                        .font(.headline).foregroundStyle(Celtic.night)
                        .padding(.horizontal, 34).padding(.vertical, 14)
                        .background(Capsule().fill(Celtic.bronzeHi))
                }
                .padding(.bottom, 50)
            }
            .padding()
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2.2).repeatForever(autoreverses: true)) { glow = true }
        }
    }
}

/// A rough standing-stone silhouette (slightly irregular top).
struct StoneSlab: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: w * 0.16, y: h))
        p.addLine(to: CGPoint(x: w * 0.06, y: h * 0.30))
        p.addLine(to: CGPoint(x: w * 0.38, y: h * 0.06))
        p.addLine(to: CGPoint(x: w * 0.66, y: 0))
        p.addLine(to: CGPoint(x: w * 0.94, y: h * 0.22))
        p.addLine(to: CGPoint(x: w * 0.86, y: h))
        p.closeSubpath()
        return p
    }
}
