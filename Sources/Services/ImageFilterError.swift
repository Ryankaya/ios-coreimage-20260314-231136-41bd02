import Foundation

enum ImageFilterError: LocalizedError {
    case invalidInputImage
    case filterUnavailable
    case outputCreationFailed

    var errorDescription: String? {
        switch self {
        case .invalidInputImage:
            return "Unable to process the selected image."
        case .filterUnavailable:
            return "The selected filter is unavailable on this device."
        case .outputCreationFailed:
            return "Failed to produce a filtered image."
        }
    }
}
