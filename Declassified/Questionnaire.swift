import SwiftUI

enum Questionnaire {
    static let questions: [(question: String, options: [String])] = [
        ("How much modeling experience do you have?",
         ["I'm brand new to modeling", "I've done a few test shoots",
          "I've worked with a few clients", "I'm signed with an agency"]),
        ("What kind of modeling interests you most?",
         ["Fashion and editorial", "Commercial and lifestyle", "Runway",
          "Fitness and activewear", "Not sure yet"]),
        ("How confident do you feel in front of a camera?",
         ["Very nervous", "A little unsure", "Fairly comfortable", "I love the camera"])
    ]

    static let goalNotes = [
        "Editorial work leans on strong angles, so give extra time to Posing.",
        "Commercial clients love natural, warm expressions. Practice Eyes that speak.",
        "Runway is your goal, so the Walking and Runway modules matter most.",
        "Fitness clients look for strong posture and controlled movement.",
        "Try every module; your strengths will show you the way."
    ]

    /// Experience sets the starting module; confidence nudges it back or forward
    static func startingModule(for answers: [Int?]) -> Int {
        var start = answers[0] ?? 0
        let confidence = answers[2] ?? 0
        if confidence <= 1 && start > 0 { start -= 1 }
        else if confidence >= 3 && start >= 2 { start += 1 }
        return min(start, Curriculum.modules.count - 1)
    }
}

struct QuestionnaireSheet: View {
    @Environment(AppState.self) private var app
    @Environment(\.dismiss) private var dismiss
    @State private var step = 0
    @State private var answers: [Int?] = [nil, nil, nil]

    private var isResult: Bool { step == Questionnaire.questions.count }

    var body: some View {
        let p = app.theme.palette
        VStack(alignment: .leading, spacing: 14) {
            // Step dots
            HStack(spacing: 6) {
                ForEach(0...Questionnaire.questions.count, id: \.self) { i in
                    Capsule()
                        .fill(i == step ? p.primary : p.line)
                        .frame(width: i == step ? 20 : 7, height: 7)
                }
            }
            .frame(maxWidth: .infinity)

            if isResult { resultView(p) } else { questionView(p) }
        }
        .padding(20)
        .padding(.top, 8)
        .frame(maxHeight: .infinity, alignment: .top)
        .background(p.background.ignoresSafeArea())
        .presentationDragIndicator(.visible)
        .interactiveDismissDisabled(!app.hasOnboarded)   // can't swipe it away the first time
        .animation(.easeInOut(duration: 0.25), value: step)
    }

    // MARK: One question
    @ViewBuilder private func questionView(_ p: Palette) -> some View {
        let q = Questionnaire.questions[step]

        Text("Questionnaire").font(.display(34)).foregroundStyle(app.theme.titleColor)

        Text(q.question)
            .font(.title3.weight(.medium))
            .card(p, fill: p.soft.opacity(0.5))

        ForEach(q.options.indices, id: \.self) { i in
            let selected = answers[step] == i
            Button { answers[step] = i } label: {
                HStack(spacing: 12) {
                    Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                        .foregroundStyle(p.primary)
                    Text(q.options[i]).fontWeight(selected ? .semibold : .regular)
                    Spacer()
                }
                .font(.subheadline)
                .foregroundStyle(p.ink)
                .padding(.horizontal, 14)
                .frame(minHeight: 48)
                .background(selected ? p.soft : p.surface, in: RoundedRectangle(cornerRadius: 12))
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(selected ? p.primary : p.line))
            }
        }

        Spacer(minLength: 8)

        HStack {
            if step > 0 {
                Button { step -= 1 } label: { Label("Back", systemImage: "chevron.left") }
                    .buttonStyle(PillButtonStyle(p: p))
            }
            Spacer()
            Button { step += 1 } label: {
                HStack(spacing: 4) { Text("Next"); Image(systemName: "chevron.right") }
            }
            .buttonStyle(PillButtonStyle(p: p, filled: true))
            .disabled(answers[step] == nil)
            .opacity(answers[step] == nil ? 0.45 : 1)
        }
    }

    // MARK: Result
    @ViewBuilder private func resultView(_ p: Palette) -> some View {
        let start = Questionnaire.startingModule(for: answers)
        let module = Curriculum.modules[start]
        let earlier = Curriculum.modules.prefix(start).map(\.name).formatted(.list(type: .and))

        Text("Your starting point").font(.display(34)).foregroundStyle(app.theme.titleColor)

        Image(systemName: module.symbol)
            .font(.system(size: 34, weight: .light))
            .foregroundStyle(p.onPrimary)
            .frame(width: 92, height: 92)
            .background(p.primary, in: Circle())
            .padding(7)
            .background(p.soft.opacity(0.5), in: Circle())
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)

        VStack(spacing: 4) {
            Text("Milestone \(start + 1) of \(Curriculum.modules.count)")
                .font(.caption.weight(.semibold)).foregroundStyle(p.muted)
            Text(module.milestone).font(.display(30)).foregroundStyle(app.theme.titleColor)
        }
        .frame(maxWidth: .infinity)

        Text(start == 0
             ? "You'll start at the very beginning, with the foundations every model needs."
             : "We've marked \(earlier) as complete. You can revisit those lessons anytime.")
            .font(.subheadline)
            .multilineTextAlignment(.center)
            .foregroundStyle(p.ink)
            .frame(maxWidth: .infinity)

        Text(Questionnaire.goalNotes[answers[1] ?? 4])
            .font(.subheadline)
            .card(p, fill: p.soft)

        Spacer(minLength: 8)

        Button("Start my journey") {
            app.applyPlacement(startAt: start)
            dismiss()
        }
        .buttonStyle(FilledButtonStyle(p: p))

        Button("Change my answers") { step -= 1 }
            .font(.footnote.weight(.semibold))
            .foregroundStyle(p.primary)
            .frame(maxWidth: .infinity)
    }
}