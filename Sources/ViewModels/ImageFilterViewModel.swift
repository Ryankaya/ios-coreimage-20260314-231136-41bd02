import SwiftUI
import UIKit

@MainActor
final class ImageFilterViewModel: ObservableObject {
    @Published private(set) var originalImage: UIImage?
    @Published private(set) var filteredImage: UIImage?
    @Published var selectedPreset: FilterPreset = .sepia {
        didSet { applyCurrentFilter() }
    }
    @Published var intensity: Float = 0.7 {
        didSet { applyCurrentFilter() }
    }
    @Published var errorMessage: String?
    @Published var statusMessage: String?

    private let filterService: ImageFiltering

    init(filterService: ImageFiltering) {
        self.filterService = filterService
    }

    func processSelectedImageData(_ data: Data?) {
        clearMessages()

        guard let data, let image = UIImage(data: data) else {
            originalImage = nil
            filteredImage = nil
            errorMessage = ImageFilterError.invalidInputImage.localizedDescription
            return
        }

        originalImage = image
        applyCurrentFilter()
    }

    func reset() {
        originalImage = nil
        filteredImage = nil
        selectedPreset = .sepia
        intensity = 0.7
        clearMessages()
    }

    private func applyCurrentFilter() {
        guard let originalImage else {
            filteredImage = nil
            return
        }

        do {
            filteredImage = try filterService.apply(filter: selectedPreset, intensity: intensity, to: originalImage)
            statusMessage = "Applied \(selectedPreset.title) at \(Int(intensity * 100))% intensity."
            errorMessage = nil
        } catch {
            filteredImage = nil
            errorMessage = error.localizedDescription
            statusMessage = nil
        }
    }

    private func clearMessages() {
        errorMessage = nil
        statusMessage = nil
    }
}
