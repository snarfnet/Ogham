import SwiftUI

struct LoreView: View {
    var body: some View {
        ZStack {
            GroveBackground()
            ScrollView {
                VStack(spacing: 20) {
                    SectionHeader(ja: "伝承", en: "Lore")
                        .padding(.top, 8)

                    ForEach(OghamData.lore) { entry in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(entry.titleJa).font(.headline).foregroundStyle(Celtic.bronzeHi)
                            Text(entry.title).font(.caption).foregroundStyle(Celtic.moss)
                            DruimDivider().padding(.vertical, 2)
                            Text(entry.bodyJa).font(.body).foregroundStyle(Celtic.mist)
                            Text(entry.body).font(.callout).foregroundStyle(Celtic.mist.opacity(0.65))
                        }
                        .stoneCard()
                    }

                    Text("字形はパブリックドメインの歴史的資料に基づく幾何学的復元です。\nGlyphs are a geometric reconstruction based on public-domain historical sources.")
                        .font(.caption2)
                        .foregroundStyle(Celtic.mist.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .padding(.top, 6)
                }
                .padding(20)
            }
        }
    }
}
