import SwiftUI

struct ContentView: View {
    private let buildMarker = "revyl-remote-build-v1"
    private let accent = Color(red: 0.00, green: 0.45, blue: 0.50)
    private let ink = Color(red: 0.10, green: 0.12, blue: 0.16)
    private let page = Color(red: 0.95, green: 0.97, blue: 0.96)

    private enum Screen {
        case home
        case details
    }

    @AppStorage("swift_minimal_note") private var note = "Remote rebuilds keep this simulator session alive."
    @AppStorage("swift_minimal_keep_loop_visible") private var keepLoopVisible = true
    @AppStorage("swift_minimal_build_validated") private var buildValidated = false
    @State private var screen: Screen = .home

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                buildCard

                if screen == .home {
                    loopCard
                } else {
                    detailsCard
                }
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(page)
        .tint(accent)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                statusPill("Revyl remote dev")
                statusPill("iOS simulator")
                if buildValidated {
                    statusPill("Build validated")
                }
            }

            Text(screen == .home ? "Remote iOS Dev Loop" : "Validation Details")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(ink)

            Text("Edit Swift on a Linux sandbox, build with a Revyl Mac runner, and reinstall into the same cloud simulator session.")
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(.secondary)
        }
    }

    private var buildCard: some View {
        card {
            Text("Current Build")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(ink)

            detailRow(label: "Build marker", value: buildMarker)
            detailRow(label: "Build system", value: "Xcode on Revyl Mac runner")
            detailRow(label: "Install target", value: "Revyl cloud iOS simulator")

            Divider()

            pipelineStep(index: "1", title: "Edit", detail: "Swift source changes on the worker.")
            pipelineStep(index: "2", title: "Remote build", detail: "Revyl snapshots the working tree and runs Xcode on a Mac runner.")
            pipelineStep(index: "3", title: "Validate", detail: "The rebuilt app is installed into this same simulator session.")
        }
    }

    private var loopCard: some View {
        card {
            Text("Feature Loop")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(ink)

            Text("Change the build marker, press r in `revyl dev --remote`, then confirm the visible value updates here.")
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(.secondary)

            TextField("Persistent note", text: $note, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(4, reservesSpace: true)

            Toggle("Keep rebuild loop visible", isOn: $keepLoopVisible)

            Button(buildValidated ? "Clear validation" : "Mark build validated") {
                buildValidated.toggle()
            }
            .buttonStyle(.bordered)

            Button("Open details") {
                screen = .details
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var detailsCard: some View {
        card {
            Text("Session State")
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(ink)

            detailRow(label: "Saved note", value: note)
            detailRow(label: "Saved toggle", value: keepLoopVisible ? "On across relaunches" : "Off across relaunches")
            detailRow(label: "Journey", value: "Sandbox edit -> remote build -> reinstall -> validate")

            Button("Back home") {
                screen = .home
            }
            .buttonStyle(.bordered)
        }
    }

    @ViewBuilder
    private func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 6)
    }

    private func statusPill(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 12, weight: .bold, design: .rounded))
            .foregroundStyle(accent)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(accent.opacity(0.10))
            .clipShape(Capsule())
    }

    private func pipelineStep(index: String, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(index)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 26, height: 26)
                .background(accent)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(ink)

                Text(detail)
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundStyle(.secondary)
            }
        }
    }

    @ViewBuilder
    private func detailRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label.uppercased())
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .foregroundStyle(.secondary)

            Text(value)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundStyle(ink)
        }
    }
}
