import SwiftUI

@main
struct ScoreViewerApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: ScoreDocument()) { file in
            ContentView(document: file.$document)
        }
        .commands {
            ViewerCommands()
        }
    }
}
