import SwiftUI

struct InscribeView: View {
    @State private var input: String =
        CommandLine.arguments.contains(where: { $0.hasPrefix("SCREENSHOT_MODE") }) ? "BRIGID" : ""
    @State private var glyphSize: CGFloat = 64
    @State private var stoneMode = false
    @FocusState private var focused: Bool

    private var cleaned: String {
        OghamData.toOgham(input).filter { $0.isLetter || $0 == " " }
    }

    var body: some View {
        ZStack {
            GroveBackground()
            ScrollView {
                VStack(spacing: 22) {
                    SectionHeader(ja: "刻む", en: "Inscribe")
                        .padding(.top, 8)

                    TextField("", text: $input, prompt: Text("名前や言葉を入力  ·  type a name").foregroundStyle(Celtic.mist.opacity(0.5)))
                        .focused($focused)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .foregroundStyle(Celtic.mist)
                        .padding(14)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Celtic.carve)
                                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Celtic.bronze.opacity(0.3)))
                        )

                    stone

                    HStack {
                        Text("大きさ").font(.caption).foregroundStyle(Celtic.mist.opacity(0.7))
                        Slider(value: $glyphSize, in: 40...110).tint(Celtic.moss)
                    }

                    Picker("", selection: $stoneMode) {
                        Text("横書き").tag(false)
                        Text("石碑").tag(true)
                    }
                    .pickerStyle(.segmented)

                    if !cleaned.trimmingCharacters(in: .whitespaces).isEmpty {
                        breakdown
                    }
                }
                .padding(20)
            }
        }
        .onTapGesture { focused = false }
    }

    // The carved stone slab holding the inscription.
    private var stone: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(LinearGradient(colors: [Celtic.stone, Celtic.stoneLo],
                                     startPoint: .top, endPoint: .bottom))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(Celtic.bronze.opacity(0.4), lineWidth: 1.5)
                )
                .shadow(color: .black.opacity(0.4), radius: 10, y: 6)

            Group {
                if cleaned.trimmingCharacters(in: .whitespaces).isEmpty {
                    Text("ᚑ")  // placeholder feel
                        .font(OghamFont.of(size: glyphSize))
                        .foregroundStyle(Celtic.bronze.opacity(0.25))
                } else if stoneMode {
                    Text(cleaned)
                        .font(OghamFont.of(size: glyphSize))
                        .foregroundStyle(Celtic.bronzeHi)
                        .rotationEffect(.degrees(-90))
                        .fixedSize()
                } else {
                    Text(cleaned)
                        .font(OghamFont.of(size: glyphSize))
                        .foregroundStyle(Celtic.bronzeHi)
                        .minimumScaleFactor(0.4)
                        .lineLimit(3)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 12)
                }
            }
            .shadow(color: Celtic.carve, radius: 0, x: 1, y: 1)
        }
        .frame(height: stoneMode ? 360 : 200)
        .animation(.easeInOut(duration: 0.25), value: stoneMode)
    }

    // Per-letter tree names beneath the inscription.
    private var breakdown: some View {
        VStack(alignment: .leading, spacing: 10) {
            DruimDivider()
            let map = Dictionary(uniqueKeysWithValues: OghamData.feda.map { ($0.id, $0) })
            ForEach(Array(cleaned.enumerated()), id: \.offset) { _, ch in
                if ch != " ", let f = map[String(ch)] {
                    HStack(spacing: 12) {
                        Text(String(ch))
                            .font(OghamFont.of(size: 30))
                            .foregroundStyle(Celtic.bronzeHi)
                            .frame(width: 44)
                        VStack(alignment: .leading, spacing: 1) {
                            Text("\(f.name) · \(f.treeJa)")
                                .font(.subheadline).foregroundStyle(Celtic.mist)
                            Text(f.meaningJa).font(.caption).foregroundStyle(Celtic.moss)
                        }
                        Spacer()
                    }
                }
            }
        }
        .stoneCard()
    }
}
