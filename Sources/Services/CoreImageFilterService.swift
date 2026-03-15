import CoreImage
import UIKit

final class CoreImageFilterService: ImageFiltering {
    private let context = CIContext()

    func apply(filter preset: FilterPreset, intensity: Float, to image: UIImage) throws -> UIImage {
        guard let cgImage = image.cgImage else {
            throw ImageFilterError.invalidInputImage
        }

        let ciImage = CIImage(cgImage: cgImage)
        guard let filter = CIFilter(name: preset.filterName) else {
            throw ImageFilterError.filterUnavailable
        }

        filter.setValue(ciImage, forKey: kCIInputImageKey)

        switch preset {
        case .sepia:
            filter.setValue(clamp(intensity), forKey: kCIInputIntensityKey)
        case .noir:
            break
        case .bloom:
            filter.setValue(clamp(intensity), forKey: kCIInputIntensityKey)
            filter.setValue(8.0 + (Double(intensity) * 12.0), forKey: kCIInputRadiusKey)
        }

        guard let outputImage = filter.outputImage,
              let outputCGImage = context.createCGImage(outputImage, from: outputImage.extent) else {
            throw ImageFilterError.outputCreationFailed
        }

        return UIImage(cgImage: outputCGImage, scale: image.scale, orientation: image.imageOrientation)
    }

    private func clamp(_ value: Float) -> Float {
        min(max(value, 0), 1)
    }
}
