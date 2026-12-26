import SwiftUI

struct PrivacyNote: View {
    static let seenKey = "privacy.noteSeen"
    static let sourceURL = URL(string: "https://github.com/solomonxie/gym-buddies")!

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 0) {
                    Image(systemName: "lock.fill")
                        .font(.title)
                        .foregroundStyle(.green)
                        .frame(width: 60, height: 60)
                        .background(Color.green.opacity(0.15), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .padding(.bottom, 14)
                        .accessibilityHidden(true)
                    Text("Your data stays\non this iPhone")
                        .font(.title2.weight(.heavy))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 6)
                    Text("Gym Buddies works offline. No account, no ads, no tracking.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 24)
                    VStack(alignment: .leading, spacing: 18) {
                        item("iphone", .blue, "Kept on your device",
                             "Workouts, logs and exercises are stored here. There are no Gym Buddies servers.")
                        item("icloud.fill", .indigo, "Your own iCloud, if you turn it on",
                             "Off by default. Turn on “Back up to iCloud” in Settings to save one file a day to iCloud Drive → Gym Buddies. Nothing passes through us.")
                        item("globe", .orange, "No network calls",
                             "The app makes no internet requests of its own.")
                        item("chevron.left.forwardslash.chevron.right", .green, "Open source",
                             "Anyone can read the code and check these promises.", link: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 24)
                .padding(.top, 36)
            }
            Button { dismiss() } label: {
                Text("Got it").font(.headline).frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
        .tint(Theme.accent)
        .presentationDragIndicator(.visible)
    }

    private func item(_ symbol: String, _ tint: Color, _ title: String, _ detail: String, link: Bool = false) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.body.weight(.semibold))
                .foregroundStyle(tint)
                .frame(width: 34, height: 34)
                .background(tint.opacity(0.15), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.weight(.semibold))
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
                if link {
                    Link(destination: Self.sourceURL) {
                        Label("github.com/solomonxie/gym-buddies", systemImage: "arrow.up.right.square")
                            .font(.subheadline)
                    }
                    .padding(.top, 2)
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}

extension View {
    func privacyNoteOnFirstLaunch() -> some View { modifier(PrivacyNoteOnFirstLaunch()) }
}

private struct PrivacyNoteOnFirstLaunch: ViewModifier {
    @Environment(AppModel.self) private var model
    @AppStorage(PrivacyNote.seenKey) private var seen = false
    @State private var showing = false

    func body(content: Content) -> some View {
        content
            .onAppear { if !seen && !model.isDemo { showing = true } }
            .sheet(isPresented: $showing, onDismiss: { seen = true }) { PrivacyNote() }
    }
}
