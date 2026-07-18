import SwiftUI

struct ContentView: View {
    @State private var tab: Int

    init(screenshotIndex: Int? = nil) {
        // Screenshot mode: land directly on a chosen tab.
        _tab = State(initialValue: screenshotIndex ?? 0)
    }

    var body: some View {
        TabView(selection: $tab) {
            HomeView(onStart: { tab = 1 })
                .tabItem { Label("森", systemImage: "tree") }
                .tag(0)
            InscribeView()
                .tabItem { Label("刻む", systemImage: "pencil.and.outline") }
                .tag(1)
            TreesView()
                .tabItem { Label("樹", systemImage: "leaf") }
                .tag(2)
            LoreView()
                .tabItem { Label("伝承", systemImage: "book.closed") }
                .tag(3)
        }
        .tint(Celtic.bronzeHi)
        .preferredColorScheme(.dark)
    }
}
