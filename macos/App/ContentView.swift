import SwiftUI

struct ContentView: View {
    @State private var coreVersion = "Checking Rust core..."

    var body: some View {
        HStack(spacing: 0) {
            sidebar

            VStack(spacing: 0) {
                header

                HStack(spacing: 16) {
                    preview
                    rightPanel
                }
                .padding(20)

                Spacer(minLength: 0)

                bottomBar
            }
            .background(Color(nsColor: .windowBackgroundColor))
        }
        .preferredColorScheme(.dark)
        .onAppear {
            coreVersion = readRustCoreVersion()
        }
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("TikTok LIVE Studio")
                .font(.headline)
                .padding(.bottom, 12)

            Label("Studio", systemImage: "video")
            Label("Scenes", systemImage: "rectangle.3.group")
            Label("Sources", systemImage: "square.stack")
            Label("Audio", systemImage: "waveform")
            Label("Settings", systemImage: "gearshape")

            Spacer()

            Text("Core \(coreVersion)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .frame(width: 210, alignment: .leading)
        .background(Color(nsColor: .controlBackgroundColor))
    }

    private var header: some View {
        HStack {
            Text("Studio")
                .font(.title2.bold())

            Spacer()

            Circle()
                .fill(.red)
                .frame(width: 8, height: 8)

            Text("OFFLINE")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            Button("Go LIVE") {}
                .buttonStyle(.borderedProminent)
                .disabled(true)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("LIVE PREVIEW")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                Text("1920 × 1080")
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
            }

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.black)

                VStack(spacing: 10) {
                    Image(systemName: "display")
                        .font(.system(size: 42))
                        .foregroundStyle(.gray)

                    Text("Preview will appear here")
                        .foregroundStyle(.white.opacity(0.75))
                }
            }
            .aspectRatio(16 / 9, contentMode: .fit)
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
    }

    private var rightPanel: some View {
        VStack(alignment: .leading, spacing: 16) {
            panel(title: "Scenes", detail: "No scenes created")
            panel(title: "Sources", detail: "Add a camera, display, or media source")
            panel(title: "Audio Mixer", detail: "No audio devices connected")
            Spacer()
        }
        .frame(width: 280)
    }

    private func panel(title: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)

            Text(detail)
                .font(.caption)
                .foregroundStyle(.secondary)

            Divider()
        }
        .padding(12)
        .background(Color(nsColor: .controlBackgroundColor))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var bottomBar: some View {
        HStack {
            Text("Project foundation")
                .font(.caption)
                .foregroundStyle(.secondary)

            Spacer()

            Text("Apple Silicon • ARM64")
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .background(Color(nsColor: .controlBackgroundColor))
    }

    private func readRustCoreVersion() -> String {
        guard let pointer = tls_core_version() else {
            return "Unavailable"
        }

        defer {
            tls_string_free(pointer)
        }

        return String(cString: pointer)
    }
}
