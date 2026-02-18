import SwiftUI

struct ViewerCommands: Commands {
    @FocusedValue(\.viewerModel) private var viewer: ViewerModel?

    var body: some Commands {
        CommandMenu("Score") {
            Button("Single Page") { viewer?.setSinglePage() }
                .keyboardShortcut("1", modifiers: [.command])
                .disabled(viewer == nil)


            Button("Two Pages (Spread)") { viewer?.setTwoUp() }
                .keyboardShortcut("2", modifiers: [.command])
                .disabled(viewer == nil)

            Divider()

            Button(viewer?.coverEnabled == true ? "Cover Page: On" : "Cover Page: Off") {
                viewer?.toggleCover()
            }
            .keyboardShortcut("b", modifiers: [.command])
            .disabled(viewer?.layout != .twoUp)
            .disabled(viewer == nil)

            Divider()

            Button("Zoom Fit (Page)") { viewer?.zoomFitPage() }
                .keyboardShortcut("0", modifiers: [.command])
                .disabled(viewer == nil)

            Button("Zoom Fit (Width)") {
                guard let viewer else { return }
                if viewer.layout != .single {
                    viewer.setSinglePage()
                }
                viewer.zoomFitWidth()
            }
            .keyboardShortcut("9", modifiers: [.command]) // ⌘9
            .disabled(viewer == nil)

            Button("Zoom In") { viewer?.zoomIn() }
                .keyboardShortcut("=", modifiers: [.command])
                .disabled(viewer == nil)

            Button("Zoom Out") { viewer?.zoomOut() }
                .keyboardShortcut("-", modifiers: [.command])
                .disabled(viewer == nil)
        }
    }
}
