
import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack(spacing: 0) {
            sidebar

            VStack(spacing: 0) {
                header

                HStack(alignment: .top, spacing: 16) {
                    previewPanel

                    controlPanel
                        .frame(width: 280)
                }
                .padding(20)

                Spacer()
            }
        }
        .frame(minWidth: 1100, minHeight: 700)
        .preferredColorScheme(.dark)
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("TikTok LIVE Studio")
                .font(.headline)

            Label("Studio", systemImage: "video")
            Label("Scenes", systemImage: "rectangle.3.group")
            Label("Sources", systemImage: "square.stack")
            Label("Audio", systemImage: "waveform")
            Label("Settings", systemImage: "gearshape")

            Spacer()

            Text("macOS Edition")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(width: 210)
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

            Button("Go LIVE") {}
                .buttonStyle(.borderedProminent)
                .disabled(true)
        }
        .padding(20)
    }

    private var previewPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("LIVE PREVIEW")
                .font(.headline)

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.black)

                VStack(spacing: 12) {
                    Image(systemName: "display")
                        .font(.system(size: 48))

                    Text("Preview will appear here")
                        .foregroundStyle(.secondary)
                }
            }
            .aspectRatio(16 / 9, contentMode: .fit)
        }
        .frame(maxWidth: .infinity)
    }

    private var controlPanel: some View {
        VStack(alignment: .leading, spacing: 20) {
            panel("Scenes", "No scenes created")
            panel("Sources", "No sources added")
            panel("Audio Mixer", "No audio devices")
        }
    }

    private func panel(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)

            Text(detail)
                .font(.caption)
                .foregroundStyle(.secondary)

            Divider()
        }
        .padding(14)
        .background(Color(nsColor: .controlBackgroundColor))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
