import SwiftUI
import Combine
import PDFKit

@MainActor
final class ViewerModel: ObservableObject {
    enum LayoutMode {
        case single
        case twoUp
    }

    @Published var layout: LayoutMode = .twoUp
    @Published var coverEnabled: Bool = false
    @Published var fitEnabled: Bool = true

//
    enum FitMode { case page, width, manual }

    @Published var fitMode: FitMode = .page
//    
    private weak var pdfView: ScorePDFView?

    func attach(pdfView: ScorePDFView) {
        self.pdfView = pdfView
        applyAll()
    }

    func setDocument(_ doc: PDFDocument?) {
        pdfView?.document = doc
        applyAll()
    }

    func setSinglePage() { layout = .single; applyLayout() }
    func setTwoUp() { layout = .twoUp; applyLayout() }
    func toggleCover() { coverEnabled.toggle(); applyLayout() }

    func zoomFit() {
        fitEnabled = true
        pdfView?.autoScales = true
    }
    
//
    func zoomFitPage() {
        fitMode = .page
        pdfView?.autoScales = true
    }

    func zoomFitWidth() {
        // 横幅フィットは単ページ用
        fitMode = .width
        applyFitWidthSinglePage()
    }
//
//
    func zoomIn() {
        guard let v = pdfView else { return }
        fitMode = .manual
        v.autoScales = false
        v.scaleFactor = min(v.scaleFactor * 1.1, v.maxScaleFactor)
    }

    func zoomOut() {
        guard let v = pdfView else { return }
        fitMode = .manual
        v.autoScales = false
        v.scaleFactor = max(v.scaleFactor / 1.1, v.minScaleFactor)
    }
//
    private func applyAll() {
        configureBase()
        applyLayout()

        switch fitMode {
        case .page:
            pdfView?.autoScales = true
        case .width:
            applyFitWidthSinglePage()
        case .manual:
            break
        }
    }
    
    private func configureBase() {
        guard let v = pdfView else { return }
        v.displayDirection = .horizontal
        v.displaysPageBreaks = false
        v.pageShadowsEnabled = false
    }

//
    private func applyLayout() {
        guard let v = pdfView else { return }
        switch layout {
        case .single:
            v.displayMode = .singlePage
            v.displaysAsBook = false
        case .twoUp:
            v.displayMode = .twoUp
            v.displaysAsBook = coverEnabled
        }
    }
//
    private func applyFitWidthSinglePage() {
        guard let v = pdfView, let doc = v.document else { return }
        guard v.displayMode == .singlePage else { return }

        DispatchQueue.main.async {
            guard let page = v.currentPage ?? doc.page(at: 0) else { return }

            let pageRect = page.bounds(for: v.displayBox)
            let viewWidth = max(v.bounds.width, 1)
            let pageWidth = max(pageRect.width, 1)

            let base = viewWidth / pageWidth

            // ★ 1%だけ大きくして、わずかに横スクロール可能にする
            let overscan: CGFloat = 1.01
            let target = base * overscan

            v.autoScales = false
            v.scaleFactor = min(max(target, v.minScaleFactor), v.maxScaleFactor)
        }
    }
//

}

