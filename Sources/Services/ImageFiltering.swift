import UIKit

protocol ImageFiltering {
    func apply(filter preset: FilterPreset, intensity: Float, to image: UIImage) throws -> UIImage
}
