import SwiftUI
import UniformTypeIdentifiers

struct ScoreDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.pdf] }

    var data: Data

    init(data: Data = Data()) {
        self.data = data
    }

    init(configuration: ReadConfiguration) throws {
        guard let fileData = configuration.file.regularFileContents else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.data = fileData
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        // 書き込みは不要ですが、DocumentAppテンプレの都合で形だけ用意します
        FileWrapper(regularFileWithContents: data)
    }
}
