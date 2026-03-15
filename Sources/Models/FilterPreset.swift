import Foundation

enum FilterPreset: String, CaseIterable, Identifiable {
    case sepia
    case noir
    case bloom

    var id: String { rawValue }

    var title: String {
        switch self {
        case .sepia:
            return "Sepia"
        case .noir:
            return "Noir"
        case .bloom:
            return "Bloom"
        }
    }

    var filterName: String {
        switch self {
        case .sepia:
            return "CISepiaTone"
        case .noir:
            return "CIPhotoEffectNoir"
        case .bloom:
            return "CIBloom"
        }
    }
}
