import SwiftUI

@main
struct CoreImageLabApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(
                viewModel: ImageFilterViewModel(
                    filterService: CoreImageFilterService()
                )
            )
        }
    }
}
