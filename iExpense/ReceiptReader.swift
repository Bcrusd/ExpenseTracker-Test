import Foundation
import Vision

enum ReceiptReader {
    static func read(_ imageData: Data) async throws -> [String] {
        var request = RecognizeTextRequest()
        request.automaticallyDetectsLanguage = true
        return try await request.perform(on: imageData).map(\.transcript)
    }
}
