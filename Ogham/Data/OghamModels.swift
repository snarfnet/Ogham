import Foundation

enum Aicme: String, CaseIterable, Identifiable {
    case beithe   // B group — strokes below the line
    case huatha   // H group — strokes above the line
    case muine    // M group — diagonal strokes
    case ailme    // A group — vowels, perpendicular strokes

    var id: String { rawValue }

    var titleJa: String {
        switch self {
        case .beithe: return "ベーハの組"
        case .huatha: return "フアハの組"
        case .muine:  return "ムンの組"
        case .ailme:  return "アルムの組（母音）"
        }
    }

    var title: String {
        switch self {
        case .beithe: return "Aicme Beithe"
        case .huatha: return "Aicme hÚatha"
        case .muine:  return "Aicme Muine"
        case .ailme:  return "Aicme Ailme"
        }
    }

    var strokeHintJa: String {
        switch self {
        case .beithe: return "幹線の下に刻む"
        case .huatha: return "幹線の上に刻む"
        case .muine:  return "幹線を斜めに横切る"
        case .ailme:  return "幹線を垂直に横切る"
        }
    }

    var strokeHint: String {
        switch self {
        case .beithe: return "strokes below the line"
        case .huatha: return "strokes above the line"
        case .muine:  return "diagonal strokes across the line"
        case .ailme:  return "perpendicular strokes across the line"
        }
    }
}

/// One of the 20 primary letters (feda) of Ogham, each tied to a tree.
struct Fid: Identifiable {
    let id: String          // the Latin letter used to render the glyph (font key)
    let letter: String      // Latin transliteration shown to the user
    let name: String        // Irish letter name (e.g. "Beith")
    let tree: String        // English tree
    let treeJa: String      // Japanese tree
    let meaning: String     // one-word / short keyword EN
    let meaningJa: String   // JA keyword
    let loreJa: String
    let lore: String
    let aicme: Aicme
    let position: Int       // 1...5 within the aicme
}

struct LoreEntry: Identifiable {
    let id = UUID()
    let titleJa: String
    let title: String
    let bodyJa: String
    let body: String
}
