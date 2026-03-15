import PhotosUI
import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel: ImageFilterViewModel
    @State private var selectedPickerItem: PhotosPickerItem?

    init(viewModel: ImageFilterViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    controlsCard
                    previewCard
                    messages
                }
                .padding()
            }
            .navigationTitle("Core Image Lab")
        }
    }

    private var controlsCard: some View {
        card(title: "Controls") {
            VStack(alignment: .leading, spacing: 12) {
                PhotosPicker(selection: $selectedPickerItem, matching: .images, photoLibrary: .shared()) {
                    Label("Choose Photo", systemImage: "photo")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .onChange(of: selectedPickerItem) { _, newItem in
                    guard let newItem else {
                        return
                    }
                    Task {
                        do {
                            let data = try await newItem.loadTransferable(type: Data.self)
                            viewModel.processSelectedImageData(data)
                        } catch {
                            viewModel.errorMessage = "Failed to load selected photo: \(error.localizedDescription)"
                        }
                    }
                }

                Picker("Filter", selection: $viewModel.selectedPreset) {
                    ForEach(FilterPreset.allCases) { preset in
                        Text(preset.title).tag(preset)
                    }
                }
                .pickerStyle(.segmented)

                VStack(alignment: .leading, spacing: 6) {
                    Text("Intensity: \(viewModel.intensity.formatted(.percent.precision(.fractionLength(0))))")
                        .font(.subheadline)
                    Slider(value: $viewModel.intensity, in: 0...1)
                }

                Button("Reset") {
                    selectedPickerItem = nil
                    viewModel.reset()
                }
                .buttonStyle(.bordered)
            }
        }
    }

    private var previewCard: some View {
        card(title: "Preview") {
            VStack(alignment: .leading, spacing: 12) {
                if let filteredImage = viewModel.filteredImage {
                    Image(uiImage: filteredImage)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    Text("Choose a photo to preview filtered output.")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    @ViewBuilder
    private var messages: some View {
        if let statusMessage = viewModel.statusMessage {
            StatusBanner(message: statusMessage, style: .success)
        }

        if let errorMessage = viewModel.errorMessage {
            StatusBanner(message: errorMessage, style: .error)
        }
    }

    private func card<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color(uiColor: .systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
        )
    }
}

private struct StatusBanner: View {
    enum Style {
        case success
        case error

        var tint: Color {
            switch self {
            case .success:
                return .green
            case .error:
                return .red
            }
        }
    }

    let message: String
    let style: Style

    var body: some View {
        Text(message)
            .font(.subheadline)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(style.tint.opacity(0.12))
            .foregroundStyle(style.tint)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
