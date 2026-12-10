import SwiftUI

struct MiseCookFlow: View {
    let recipe: EmberRecipe
    let competition: EmberCompetition?
    @EnvironmentObject private var store: EmberStore
    @EnvironmentObject private var wire: MiseContestWire
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @AppStorage("mise.fahrenheit") private var fahrenheit = false
    @State private var phase = MiseServicePhase.preparation
    @State private var run: MiseThermalRun
    @State private var runID = UUID()
    @State private var marinade = ""
    @State private var spice = ""
    @State private var aging = ""
    @State private var picker: MisePrepField?
    @State private var showingBrief = false
    @State private var leaveAlert = false
    @State private var result: EmberCookResult?
    @State private var paused = false

    init(recipe: EmberRecipe, competition: EmberCompetition? = nil) {
        self.recipe = recipe
        self.competition = competition
        _run = State(initialValue: MiseThermalRun(target: recipe.targetTemperature, stationSeconds: recipe.stationSeconds, method: recipe.method))
    }

    var body: some View {
        VStack(spacing: 0) {
            MiseStationHeader(phase: phase, onClose: close)
            ScrollViewReader { reader in
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Color.clear.frame(height: 0).id("station-top")
                        switch phase {
                        case .preparation: preparation
                        case .fire: onFire
                        case .rest: resting
                        case .receipt:
                            if let result { receipt(result) }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 14)
                }
                .onChange(of: phase) { _, _ in reader.scrollTo("station-top", anchor: .top) }
            }
            footer
        }
        .background(MiseInk.canvas.ignoresSafeArea())
        .foregroundStyle(MiseInk.text)
        .preferredColorScheme(.dark)
        .interactiveDismissDisabled(phase == .fire || phase == .rest)
        .onAppear { prepareDefaults() }
        .task(id: phase) { await clockStation() }
        .sheet(item: $picker) { field in
            MisePrepPicker(field: field, options: options(for: field), selection: value(for: field),
                           detail: { optionNote($0, field: field) }) { select($0, for: field) }
        }
        .alert("Leave this cook?", isPresented: $leaveAlert) {
            Button("Keep cooking", role: .cancel) {}
            Button("Leave station", role: .destructive) { dismiss() }
        } message: { Text("This unfinished dish will be discarded.") }
    }

    private var preparation: some View {
        Group {
            MisePreparationHero(recipe: recipe)
            HStack(alignment: .top) {
                stat("Target", recipe.targetLabel)
                Divider().overlay(MiseInk.edge)
                stat("Center", MiseUnits.temperature(recipe.targetTemperature, fahrenheit: fahrenheit))
                Divider().overlay(MiseInk.edge)
                stat("Cook time", "~\(recipe.stationSeconds)s")
            }
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, 3)
            brief
            VStack(alignment: .leading, spacing: 9) {
                sectionTitle("Mise en place")
                VStack(spacing: 0) {
                    MisePrepOptionLine(field: .marinade, value: marinade) { picker = .marinade }
                    Divider().overlay(MiseInk.edge).padding(.leading, 59)
                    MisePrepOptionLine(field: .spice, value: spice) { picker = .spice }
                    Divider().overlay(MiseInk.edge).padding(.leading, 59)
                    MisePrepOptionLine(field: .aging, value: aging) { picker = .aging }
                }
                .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 15))
            }
        }
    }

    private var brief: some View {
        VStack(alignment: .leading, spacing: 11) {
            Button {
                withAnimation(.easeOut(duration: 0.18)) { showingBrief.toggle() }
            } label: {
                HStack(spacing: 9) {
                    Image(systemName: "list.clipboard").foregroundStyle(MiseInk.blue)
                    Text("Chef’s brief").font(MiseType.strong(16))
                    Spacer()
                    Image(systemName: showingBrief ? "chevron.up" : "chevron.down")
                        .font(.system(size: 12, weight: .semibold)).foregroundStyle(MiseInk.muted)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityValue(showingBrief ? "Expanded" : "Collapsed")
            if showingBrief {
                Text(recipe.tip).font(MiseType.body(15)).foregroundStyle(MiseInk.text)
                Text("\(recipe.marinade) · \(recipe.spice) · \(recipe.aging)")
                    .font(MiseType.strong(14)).foregroundStyle(MiseInk.blue)
                let gear = store.gearBonus(for: recipe)
                let pantry = store.pantryBonus(for: recipe)
                if gear > 0 || pantry > 0 {
                    Text("Station bonuses: gear +\(gear) · pantry +\(pantry)")
                        .font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
                }
                if let competition {
                    Text("Competition target: \(competition.targetScore) points.")
                        .font(MiseType.body(14)).foregroundStyle(MiseInk.muted)
                }
            }
        }
        .padding(15)
        .background(MiseInk.blue.opacity(0.055), in: RoundedRectangle(cornerRadius: 13))
        .overlay { RoundedRectangle(cornerRadius: 13).strokeBorder(MiseInk.blue.opacity(0.19), lineWidth: 0.8) }
    }

    private var onFire: some View {
        Group {
            activeHeading(method: recipe.method.rawValue)
            MiseProbeFace(run: run, fahrenheit: fahrenheit, resting: false)
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    MiseStationCaption(recipe.method.heatControlName)
                    Spacer()
                    Text("\(Int((run.heat * 100).rounded()))%")
                        .font(MiseType.mono(13)).foregroundStyle(MiseInk.blue)
                }
                HStack {
                    Image(systemName: "flame").font(.system(size: 13))
                    Slider(value: $run.heat, in: 0.10...1).tint(MiseInk.blue)
                        .accessibilityLabel("Heat intensity")
                    Image(systemName: "flame.fill").font(.system(size: 17))
                }
                .foregroundStyle(MiseInk.muted)
                Divider().overlay(MiseInk.edge)
                HStack(spacing: 16) {
                    MiseSurfaceRail(side: "SIDE A", exposure: run.sideA, description: run.browningLabel(run.sideA), active: run.isFirstSide)
                    MiseSurfaceRail(side: "SIDE B", exposure: run.sideB, description: run.browningLabel(run.sideB), active: !run.isFirstSide)
                }
                if !run.liquidFinish {
                    stationControl(recipe.method.turnAction, "arrow.triangle.2.circlepath") {
                        run.turn()
                        MiseFeedback.tap()
                    }
                    if let action = recipe.method.liquidAction {
                        stationControl(action, "drop.fill") {
                            run.startLiquidFinish()
                            MiseFeedback.tap()
                        }
                    }
                } else {
                    Label("Finishing in liquid · gentle heat 24–52%", systemImage: "drop.fill")
                        .font(MiseType.strong(14)).foregroundStyle(MiseInk.blue)
                }
            }
            .padding(15)
            .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 15))
            hint(run.fireHint())
        }
    }

    private func stationControl(_ label: String, _ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(label, systemImage: symbol)
                .font(MiseType.strong(16))
                .frame(maxWidth: .infinity, minHeight: 43)
                .background(MiseInk.raised, in: RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }

    private var resting: some View {
        Group {
            activeHeading(method: "Resting board")
            MiseProbeFace(run: run, fahrenheit: fahrenheit, resting: true)
            HStack(spacing: 8) {
                stat("Center", MiseUnits.temperature(Int(run.currentTemperature.rounded()), fahrenheit: fahrenheit))
                stat("Crust", "\(Int((run.searScore * 100).rounded()))%")
                stat("Turns", String(run.turns))
            }
            .padding(.vertical, 16)
            .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 14))
            hint(run.restHint())
        }
    }

    private func receipt(_ result: EmberCookResult) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            MisePreparationHero(recipe: recipe)
            HStack(alignment: .lastTextBaseline, spacing: 6) {
                Text("\(result.score)").font(MiseType.display(66)).foregroundStyle(MiseInk.blue)
                Text("/ 100").font(MiseType.mono(16)).foregroundStyle(MiseInk.muted)
                Spacer()
                VStack(alignment: .trailing, spacing: 5) {
                    MiseStationCaption("Service grade")
                    Text(grade(for: result.score)).font(MiseType.strong(18))
                }
            }
            VStack(alignment: .leading, spacing: 15) {
                resultMeter("Crust", result.crust)
                resultMeter("Juiciness", result.juiciness)
                resultMeter("Doneness", result.doneness)
            }
            .padding(15)
            .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 14))
            HStack {
                Label("+\(result.xp) XP", systemImage: "sparkle")
                Spacer()
                Label("+\(result.credits) credits", systemImage: "circle.hexagongrid")
            }
            .font(MiseType.strong(15))
            .foregroundStyle(MiseInk.blue)
            if let competition {
                hint(result.wonCompetition
                    ? "You met the \(competition.targetScore)-point target in \(competition.name)."
                    : "The judges asked for \(competition.targetScore) points. Replay the ticket to challenge your score.")
            }
            VStack(alignment: .leading, spacing: 8) {
                MiseStationCaption("Chef’s notes")
                Text(review(for: result)).font(MiseType.body(15)).foregroundStyle(MiseInk.text)
            }
            Button {
                repeatService()
            } label: {
                Label("Cook this ticket again", systemImage: "arrow.counterclockwise")
                    .font(MiseType.strong(15))
                    .foregroundStyle(MiseInk.blue)
                    .frame(minHeight: 42)
            }
            .buttonStyle(.plain)
        }
    }

    private var footer: some View {
        VStack(spacing: 6) {
            if paused && (phase == .fire || phase == .rest) {
                Text("Service paused").font(MiseType.mono(11)).foregroundStyle(MiseInk.blue)
            }
            HStack(spacing: 10) {
                if phase == .fire || phase == .rest {
                    Button { paused.toggle() } label: {
                        Image(systemName: paused ? "play.fill" : "pause.fill")
                            .font(.system(size: 18))
                            .frame(width: 48, height: 52)
                            .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 13))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(paused ? "Resume service" : "Pause service")
                }
                switch phase {
                case .preparation:
                    MiseStationAction(label: "Start cooking", icon: "flame.fill") { go(.fire) }
                case .fire:
                    MiseStationAction(label: "Move to resting board", icon: "arrow.right") { go(.rest) }
                case .rest:
                    MiseStationAction(label: "Plate & serve", icon: "fork.knife") { finishService() }
                case .receipt:
                    MiseStationAction(label: "Finish service", icon: "checkmark") { dismiss() }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
        .background(MiseInk.canvas)
    }

    private func stat(_ label: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            MiseStationCaption(label)
            Text(detail).font(MiseType.strong(15)).minimumScaleFactor(0.83)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title.uppercased()).font(MiseType.display(26))
    }

    private func activeHeading(method: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            MiseStationCaption(method)
            Text(recipe.name.uppercased()).font(MiseType.display(31)).fixedSize(horizontal: false, vertical: true)
        }
    }

    private func hint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 9) {
            Image(systemName: "lightbulb").font(.system(size: 14)).foregroundStyle(MiseInk.blue).padding(.top, 2)
            Text(text).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func resultMeter(_ name: String, _ value: Int) -> some View {
        VStack(spacing: 7) {
            HStack {
                Text(name).font(MiseType.strong(15))
                Spacer()
                Text("\(value)%").font(MiseType.mono(12)).foregroundStyle(MiseInk.blue)
            }
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(MiseInk.raised)
                    Capsule().fill(MiseInk.blue).frame(width: proxy.size.width * CGFloat(max(0, min(100, value))) / 100)
                }
            }
            .frame(height: 4)
        }
    }

    private func options(for field: MisePrepField) -> [String] {
        switch field {
        case .marinade: store.marinades(for: recipe)
        case .spice: store.spices(for: recipe)
        case .aging: store.agingOptions(for: recipe)
        }
    }

    private func value(for field: MisePrepField) -> String {
        switch field {
        case .marinade: marinade
        case .spice: spice
        case .aging: aging
        }
    }

    private func optionNote(_ option: String, field: MisePrepField) -> String? {
        switch field {
        case .aging:
            switch option {
            case "Fresh cut": return "Use the cut as prepared, with its natural flavor."
            case "Short salt rest": return "A brief salt rest seasons the surface."
            case "Overnight salt": return "A dry salt rest draws seasoning deeper into the cut."
            case "Overnight brine": return "A salted bath seasons the cut and helps it retain moisture."
            case "Wet-aged": return "A sealed rest develops tenderness and a mild flavor."
            case "Dry-aged": return "Controlled aging concentrates the flavor and dries the surface."
            default: return nil
            }
        case .marinade, .spice:
            if let ingredient = store.pantry.first(where: { $0.name == option }) { return ingredient.subtitle }
            if field == .marinade {
                return store.recipes.first { $0.marinade == option }?.marinadeProfile.note
            }
            return store.recipes.first { $0.spice == option }?.spiceProfile.note
        }
    }

    private func select(_ value: String, for field: MisePrepField) {
        switch field {
        case .marinade: marinade = value
        case .spice: spice = value
        case .aging: aging = value
        }
        MiseFeedback.tap()
    }

    private func prepareDefaults() {
        if marinade.isEmpty { marinade = options(for: .marinade).first ?? recipe.marinade }
        if spice.isEmpty { spice = options(for: .spice).first ?? recipe.spice }
        if aging.isEmpty { aging = options(for: .aging).first ?? recipe.aging }
    }

    private func close() {
        if phase == .fire || phase == .rest { leaveAlert = true } else { dismiss() }
    }

    private func go(_ next: MiseServicePhase) {
        MiseFeedback.tap()
        paused = false
        phase = next
    }

    private func grade(for score: Int) -> String {
        switch score {
        case 94...: "Chef’s table"
        case 84...: "Excellent"
        case 70...: "Well executed"
        case 52...: "Promising"
        default: "Keep practicing"
        }
    }

    private func review(for result: EmberCookResult) -> String {
        if abs(run.currentTemperature - run.target) > 4 {
            let comparison = run.currentTemperature > run.target ? "above" : "below"
            return "Your center finished \(comparison) target. Pull at \(MiseUnits.temperature(Int(run.pullTemperature), fahrenheit: fahrenheit)) and allow for carryover heat."
        }
        if run.searScore < 0.84 {
            return "Give each side time to turn golden. A balanced sear builds a consistent crust."
        }
        if run.restScore < 0.86 {
            return "Plate inside the blue timer window to preserve more juice."
        }
        if !store.isMarinadeMatch(marinade, for: recipe) || !store.isSpiceMatch(spice, for: recipe) || aging != recipe.aging {
            return "The cook was on target. Check the chef’s brief for the cut’s preferred seasoning and conditioning."
        }
        return "Balanced browning, accurate heat and a measured rest brought this ticket together."
    }

    private func finishService() {
        guard result == nil else { return }
        let receipt = store.finish(recipe: recipe, marinade: marinade, spice: spice, aging: aging,
                                   temperature: run.currentTemperature, sear: run.searScore, rest: run.restScore,
                                   competition: competition, runID: runID)
        result = receipt
        if let competition {
            wire.submit(score: receipt.score, competitionID: competition.id, entryID: receipt.id)
        }
        go(.receipt)
    }

    private func repeatService() {
        run = MiseThermalRun(target: recipe.targetTemperature, stationSeconds: recipe.stationSeconds, method: recipe.method)
        runID = UUID()
        result = nil
        go(.preparation)
    }

    @MainActor private func clockStation() async {
        let clockPhase = phase
        guard clockPhase == .fire || clockPhase == .rest else { return }
        var previous = ProcessInfo.processInfo.systemUptime
        while !Task.isCancelled {
            do { try await Task.sleep(for: .milliseconds(130)) } catch { return }
            guard phase == clockPhase else { return }
            let now = ProcessInfo.processInfo.systemUptime
            let step = now - previous
            previous = now
            guard scenePhase == .active, !leaveAlert, !paused, step < 1.0 else { continue }
            if phase == .fire { run.heatFor(step) } else { run.restFor(step) }
        }
    }
}
