import SwiftUI

struct MiseCompetitionView: View {
    @EnvironmentObject private var store: EmberStore
    @EnvironmentObject private var wire: MiseContestWire
    @State private var selected: EmberCompetition?
    @State private var filter = MiseContestFilter.open

    private var entries: [EmberCompetition] {
        store.competitions.filter { filter == .won ? store.hasWon($0) : !store.hasWon($0) }
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 17) {
                HStack {
                    MiseStationCaption("Competition kitchen")
                    Spacer()
                    HStack(spacing: 6) {
                        Circle().fill(wire.isLive ? MiseInk.blue : MiseInk.muted).frame(width: 6, height: 6)
                        Text(wire.statusLabel).font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
                    }
                }
                VStack(alignment: .leading, spacing: 5) {
                    Text("Chef’s circuit").font(MiseType.display(42))
                    Text("Cook the judges’ ticket and beat the target score.")
                        .font(MiseType.body(16)).foregroundStyle(MiseInk.muted)
                }
                filters
                if let featured = entries.first, let recipe = store.recipe(withID: featured.recipeID) {
                    Button { selected = featured } label: { featuredCard(featured, recipe: recipe) }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("circuit.featured")
                    if entries.count > 1 {
                        ForEach(entries.dropFirst()) { event in
                            if let recipe = store.recipe(withID: event.recipeID) {
                                Button { selected = event } label: { contestRow(event, recipe: recipe) }
                                    .buttonStyle(.plain)
                            }
                        }
                    }
                } else {
                    Image(systemName: filter == .won ? "trophy" : "checkmark.seal")
                        .font(.system(size: 29, weight: .light)).foregroundStyle(MiseInk.blue)
                        .padding(.top, 20)
                    Text(filter == .won ? "Your first win awaits" : "Circuit complete")
                        .font(MiseType.display(28))
                    Text(filter == .won ? "Enter an open competition and reach its target. Your winning tickets will appear here." : "You’ve won every ticket. Open the Won tab to defend a score.")
                        .font(MiseType.body(16)).foregroundStyle(MiseInk.muted)
                    Button(filter == .won ? "View open tickets" : "View winning tickets") {
                        filter = filter == .won ? .open : .won
                    }
                    .buttonStyle(.plain).font(MiseType.strong(16)).foregroundStyle(MiseInk.blue)
                    .padding(.vertical, 7)
                }
            }
            .padding(.horizontal, 19)
            .padding(.top, 10)
            .padding(.bottom, 28)
        }
        .background(MiseInk.canvas.ignoresSafeArea())
        .foregroundStyle(MiseInk.text)
        .onAppear { wire.open() }
        .onDisappear { wire.close() }
        .sheet(item: $selected) { event in
            if let recipe = store.recipe(withID: event.recipeID) {
                MiseContestTicket(event: event, recipe: recipe)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var filters: some View {
        HStack(spacing: 7) {
            ForEach(MiseContestFilter.allCases, id: \.self) { item in
                Button {
                    withAnimation(.easeOut(duration: 0.16)) { filter = item }
                } label: {
                    HStack(spacing: 7) {
                        Text(item.rawValue)
                        if item == .won {
                            Text("\(store.competitions.filter { store.hasWon($0) }.count)")
                                .font(MiseType.mono(10))
                        }
                    }
                    .font(MiseType.strong(14))
                    .foregroundStyle(item == filter ? MiseInk.canvas : MiseInk.text)
                    .padding(.horizontal, 15)
                    .frame(minHeight: 36)
                    .background(item == filter ? MiseInk.blue : MiseInk.panel, in: Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(item == filter ? .isSelected : [])
            }
        }
    }

    private func featuredCard(_ event: EmberCompetition, recipe: EmberRecipe) -> some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { proxy in
                MiseRecipePhoto(recipe: recipe).frame(width: proxy.size.width, height: proxy.size.height).clipped()
            }
            LinearGradient(colors: [.black.opacity(0.13), .black.opacity(0.12), .black.opacity(0.90)], startPoint: .top, endPoint: .bottom)
            VStack(alignment: .leading, spacing: 6) {
                Label("\(event.targetScore) POINT TARGET", systemImage: "scope")
                    .font(MiseType.mono(10)).tracking(0.8).foregroundStyle(MiseInk.blue)
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(event.name.uppercased()).font(MiseType.display(32)).minimumScaleFactor(0.76)
                        Text(recipe.name).font(MiseType.body(15)).foregroundStyle(.white.opacity(0.82))
                    }
                    Spacer(minLength: 8)
                    Image(systemName: "arrow.up.right").font(.system(size: 15, weight: .semibold))
                        .frame(width: 35, height: 35)
                        .background(MiseInk.blue, in: Circle())
                        .foregroundStyle(MiseInk.canvas)
                }
            }
            .foregroundStyle(.white)
            .padding(16)
        }
        .frame(height: 202)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private func contestRow(_ event: EmberCompetition, recipe: EmberRecipe) -> some View {
        HStack(spacing: 12) {
            MiseRecipePhoto(recipe: recipe)
                .frame(width: 58, height: 62)
                .clipShape(RoundedRectangle(cornerRadius: 9))
            VStack(alignment: .leading, spacing: 4) {
                Text(event.name).font(MiseType.strong(17))
                    .multilineTextAlignment(.leading)
                Text("\(event.targetScore) pts  ·  \(event.prize) credits")
                    .font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
            }
            Spacer(minLength: 5)
            Image(systemName: store.hasWon(event) ? "checkmark.seal.fill" : "chevron.right")
                .font(.system(size: 14, weight: .medium)).foregroundStyle(MiseInk.blue)
        }
        .padding(10)
        .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 14))
    }
}

private enum MiseContestFilter: String, CaseIterable {
    case open = "Open"
    case won = "Won"
}

private struct MiseContestTicket: View {
    let event: EmberCompetition
    let recipe: EmberRecipe
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: EmberStore
    @EnvironmentObject private var wire: MiseContestWire
    @State private var cooking = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                MiseStationCaption("Competition ticket")
                Spacer()
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 13, weight: .bold)).frame(width: 38, height: 38)
                        .background(MiseInk.panel, in: Circle())
                }
                .buttonStyle(.plain).accessibilityLabel("Close competition")
            }
            .padding(.horizontal, 19)
            .padding(.top, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 17) {
                    Text(event.name.uppercased()).font(MiseType.display(37))
                    Text(event.subtitle).font(MiseType.body(16)).foregroundStyle(MiseInk.muted)
                    MisePreparationHero(recipe: recipe)
                    HStack(spacing: 10) {
                        metric("Judges’ target", "\(event.targetScore) pts", "scope")
                        metric("First win", "\(event.prize) credits", "trophy")
                    }
                    standings
                }
                .padding(20)
            }
            MiseStationAction(label: store.hasWon(event) ? "Defend your score" : "Cook competition ticket", icon: "arrow.right") {
                cooking = true
            }
            .padding(.horizontal, 19)
            .padding(.vertical, 8)
        }
        .foregroundStyle(MiseInk.text)
        .background(MiseInk.canvas.ignoresSafeArea())
        .presentationBackground(MiseInk.canvas)
        .preferredColorScheme(.dark)
        .onAppear {
            wire.open()
            wire.watch(competitionID: event.id)
        }
        .fullScreenCover(isPresented: $cooking, onDismiss: { wire.watch(competitionID: event.id) }) {
            MiseCookFlow(recipe: recipe, competition: event)
        }
    }

    private func metric(_ label: String, _ amount: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Label(label.uppercased(), systemImage: icon)
                .font(MiseType.mono(9))
                .foregroundStyle(MiseInk.muted)
            Text(amount).font(MiseType.strong(20)).foregroundStyle(MiseInk.blue)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(13)
        .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 12))
    }

    private var standings: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text("STANDINGS").font(MiseType.display(24))
                Spacer()
                Text(wire.statusLabel).font(MiseType.mono(9)).foregroundStyle(MiseInk.muted)
            }
            let ranks = wire.standings(for: event.id)
            if ranks.isEmpty {
                Text(wire.isLive
                     ? "The board is open. Finish this ticket to post a score."
                     : "Play this ticket offline. Your score will sync when the circuit connects.")
                    .font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
            } else {
                VStack(spacing: 0) {
                    ForEach(Array(ranks.enumerated()), id: \.element.id) { index, rank in
                        HStack(spacing: 12) {
                            Text(String(format: "%02d", index + 1)).font(MiseType.mono(12)).foregroundStyle(MiseInk.muted)
                            Text(rank.chef).font(MiseType.strong(15))
                            if rank.isYours { Text("YOU").font(MiseType.mono(9)).foregroundStyle(MiseInk.blue) }
                            Spacer()
                            Text("\(rank.score)").font(MiseType.mono(14)).foregroundStyle(MiseInk.blue)
                        }
                        .padding(.vertical, 9)
                        if index < ranks.count - 1 { Divider().overlay(MiseInk.edge) }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 14))
    }
}
