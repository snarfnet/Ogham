import SwiftUI

struct TreesView: View {
    @State private var selected: Fid?

    var body: some View {
        ZStack {
            GroveBackground()
            ScrollView {
                VStack(spacing: 20) {
                    SectionHeader(ja: "樹の文字", en: "The Tree Alphabet")
                        .padding(.top, 8)

                    ForEach(Aicme.allCases) { aicme in
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 8) {
                                Text(aicme.titleJa).font(.subheadline.bold())
                                    .foregroundStyle(Celtic.bronzeHi)
                                Text(aicme.strokeHintJa).font(.caption2)
                                    .foregroundStyle(Celtic.mist.opacity(0.6))
                            }
                            let group = OghamData.feda.filter { $0.aicme == aicme }
                            ForEach(group) { fid in
                                row(fid)
                            }
                        }
                    }
                }
                .padding(20)
            }
        }
        .sheet(item: $selected) { fid in TreeDetail(fid: fid) }
    }

    private func row(_ fid: Fid) -> some View {
        Button { selected = fid } label: {
            HStack(spacing: 14) {
                Text(fid.id)
                    .font(OghamFont.of(size: 40))
                    .foregroundStyle(Celtic.bronzeHi)
                    .frame(width: 60, height: 54)
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(fid.name)  (\(fid.letter))")
                        .font(.headline).foregroundStyle(Celtic.mist)
                    Text("\(fid.treeJa) · \(fid.tree)")
                        .font(.caption).foregroundStyle(Celtic.moss)
                }
                Spacer()
                Text(fid.meaningJa).font(.caption).foregroundStyle(Celtic.bronze)
            }
            .stoneCard()
        }
        .buttonStyle(.plain)
    }
}

struct TreeDetail: View {
    let fid: Fid
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            GroveBackground()
            ScrollView {
                VStack(spacing: 20) {
                    Text(fid.id)
                        .font(OghamFont.of(size: 120))
                        .foregroundStyle(Celtic.bronzeHi)
                        .padding(.top, 30)
                    Text("\(fid.name)  ·  \(fid.letter)")
                        .font(.title2.bold()).foregroundStyle(Celtic.mist)
                    Text("\(fid.treeJa)  /  \(fid.tree)")
                        .font(.headline).foregroundStyle(Celtic.moss)

                    VStack(alignment: .leading, spacing: 14) {
                        detail(ja: fid.meaningJa, en: fid.meaning, label: "意味 · Meaning")
                        DruimDivider()
                        Text(fid.loreJa).font(.body).foregroundStyle(Celtic.mist)
                        Text(fid.lore).font(.callout).foregroundStyle(Celtic.mist.opacity(0.7))
                        DruimDivider()
                        Text("\(fid.aicme.titleJa) · \(fid.position)本目 — \(fid.aicme.strokeHintJa)")
                            .font(.caption).foregroundStyle(Celtic.mist.opacity(0.6))
                    }
                    .stoneCard()
                }
                .padding(20)
            }
        }
        .overlay(alignment: .topTrailing) {
            Button { dismiss() } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2).foregroundStyle(Celtic.mist.opacity(0.7))
            }
            .padding()
        }
    }

    private func detail(ja: String, en: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.caption2).foregroundStyle(Celtic.bronze)
            Text(ja).font(.title3.bold()).foregroundStyle(Celtic.bronzeHi)
            Text(en).font(.caption).foregroundStyle(Celtic.mist.opacity(0.6))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
