import SwiftUI

struct ScreenScaffold<Content: View>: View {
    @Environment(AppState.self) private var app
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        let p = app.theme.palette
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                MiniTracker()
                Text(title)
                    .font(.display(40))
                    .foregroundStyle(app.theme == .midnight ? p.ink : p.primary)
                content
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(p.background.ignoresSafeArea())
    }
}

struct MiniTracker: View {
    @Environment(AppState.self) private var app
    @State private var showSettings = false

    var body: some View {
        let p = app.theme.palette
        HStack(spacing: 10) {
            Text("Milestone \(app.currentMilestone) of 5")
                .font(.caption)
                .foregroundStyle(p.muted)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(p.line)
                    Capsule().fill(p.primary)
                        .frame(width: geo.size.width * app.progress)
                }
            }
            .frame(height: 6)

            Text("\(Int(app.progress * 100))%")
                .font(.caption.weight(.semibold))
                .monospacedDigit()
                .foregroundStyle(p.ink)

            Button { showSettings = true } label: {
                Image(systemName: "gearshape")
                    .frame(width: 40, height: 40)
                    .background(p.surface, in: Circle())
                    .overlay(Circle().stroke(p.line))
            }
            .foregroundStyle(p.ink)
            .accessibilityLabel("Settings")
        }
        .sheet(isPresented: $showSettings) { SettingsSheet() }
    }
}