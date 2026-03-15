# Core Image Lab (`ios-coreimage-20260314-231136-41bd02`)

A minimal, runnable SwiftUI iOS app that demonstrates **Core Image** in an MVVM architecture.

## Feature Demonstrated
- Imports a photo with `PhotosPicker`.
- Applies real Core Image filters (`CISepiaTone`, `CIPhotoEffectNoir`, `CIBloom`) with live intensity changes.
- Renders output through `CIContext` and displays the filtered result in SwiftUI.

## Architecture (MVVM)
- `Models`: `FilterPreset`
- `Services`: `CoreImageFilterService` behind `ImageFiltering` protocol
- `ViewModels`: `ImageFilterViewModel`
- `Views`: `ContentView`, `StatusBanner`

## Apple Documentation Used
- https://developer.apple.com/documentation/coreimage
- https://developer.apple.com/documentation/coreimage/cifilter
- https://developer.apple.com/documentation/coreimage/ciimage

## Run
1. Generate project files:
   ```bash
   xcodegen generate
   ```
2. Open `CoreImageLab.xcodeproj` and run on iOS simulator or device.
