import SwiftUI
import PDFKit

final class ScorePDFView: PDFView {
    override var acceptsFirstResponder: Bool { true }

    private var didInitialResize = false

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()

        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            // 矢印キーが効くように
            self.window?.makeFirstResponder(self)

            // 初回だけ画面一杯へ
            if !self.didInitialResize, let window = self.window, let screen = window.screen {
                self.didInitialResize = true
                window.setFrame(screen.visibleFrame, display: true, animate: false)
            }
        }
    }

    override func keyDown(with event: NSEvent) {
        switch event.keyCode {
        case 123: goToPreviousPage(nil) // ←
        case 124: goToNextPage(nil)     // →
        default: super.keyDown(with: event)
        }
    }
}


struct PDFKitView: NSViewRepresentable {
    @ObservedObject var viewer: ViewerModel
    let pdfDocument: PDFDocument?

    func makeNSView(context: Context) -> ScorePDFView {
        let v = ScorePDFView()
        viewer.attach(pdfView: v)
        v.document = pdfDocument
        return v
    }

    func updateNSView(_ nsView: ScorePDFView, context: Context) {
        viewer.attach(pdfView: nsView)
        viewer.setDocument(pdfDocument)
    }
}
