import SwiftUI

/// Palette: a standing stone in a misty forest clearing at dawn.
/// Mossy greens, weathered granite, and a bronze/gold accent.
enum Celtic {
    static let night   = Color(red: 0.09, green: 0.13, blue: 0.12)  // deep forest
    static let stone   = Color(red: 0.30, green: 0.33, blue: 0.31)  // granite
    static let stoneLo = Color(red: 0.18, green: 0.21, blue: 0.20)
    static let moss    = Color(red: 0.42, green: 0.53, blue: 0.35)  // lichen green
    static let mossDim = Color(red: 0.27, green: 0.36, blue: 0.26)
    static let bronze  = Color(red: 0.78, green: 0.62, blue: 0.34)  // carved gold
    static let bronzeHi = Color(red: 0.92, green: 0.80, blue: 0.52)
    static let mist    = Color(red: 0.80, green: 0.84, blue: 0.80)  // pale text
    static let carve   = Color(red: 0.12, green: 0.15, blue: 0.14)  // incised shadow
    static let parchment = Color(red: 0.90, green: 0.87, blue: 0.78)
}

enum OghamFont {
    static func of(size: CGFloat) -> Font { .custom("Ogham", size: size) }
}

/// Forest-clearing gradient background with a soft ground mist.
struct GroveBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Celtic.night, Celtic.stoneLo, Celtic.night],
                startPoint: .top, endPoint: .bottom
            )
            RadialGradient(
                colors: [Celtic.moss.opacity(0.22), .clear],
                center: .init(x: 0.5, y: 0.85), startRadius: 8, endRadius: 460
            )
        }
        .ignoresSafeArea()
    }
}

/// A carved granite card.
struct StoneCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        content
            .padding(18)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(
                        LinearGradient(colors: [Celtic.stone, Celtic.stoneLo],
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(Celtic.bronze.opacity(0.35), lineWidth: 1)
                    )
            )
            .shadow(color: .black.opacity(0.35), radius: 8, y: 4)
    }
}

extension View {
    func stoneCard() -> some View { StoneCard { self } }
}

/// A horizontal Ogham stemline divider (the druim).
struct DruimDivider: View {
    var body: some View {
        Rectangle()
            .fill(Celtic.bronze.opacity(0.55))
            .frame(height: 2)
            .frame(maxWidth: .infinity)
    }
}

struct SectionHeader: View {
    let ja: String
    let en: String
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(ja).font(.headline).foregroundStyle(Celtic.bronzeHi)
            Text(en).font(.caption).foregroundStyle(Celtic.mist.opacity(0.7))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
