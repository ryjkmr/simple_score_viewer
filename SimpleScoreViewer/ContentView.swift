import SwiftUI
import PDFKit

struct ContentView: View {
    @Binding var document: ScoreDocument
    @StateObject private var viewer = ViewerModel()

    var body: some View {
        let pdfDoc = PDFDocument(data: document.data)

        PDFKitView(viewer: viewer, pdfDocument: pdfDoc)
            .focusedSceneValue(\.viewerModel, viewer)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.0001))
    }
}

