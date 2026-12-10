import SwiftUI

struct MiseStationCaption: View {
    let title: String
    init(_ title: String) { self.title = title }

    var body: some View {
        Text(title.uppercased())
            .font(MiseType.mono(10))
            .tracking(1.05)
            .foregroundStyle(MiseInk.muted)
    }
}

struct MiseStationAction: View {
    let label: String
    let icon: String
    let action: () -> Void
    var body: some View {
        MiseSolidButton(title: label, symbol: icon, action: action)
        .accessibilityLabel(label)
        .accessibilityIdentifier("station.action.\(label)")
    }
}

struct MiseStationHeader: View {
    let phase: MiseServicePhase
    let onClose: () -> Void
    var body: some View {
        HStack(spacing: 12) {
            Button(action: onClose) {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .frame(width: 42, height: 42)
                    .background(MiseInk.panel, in: Circle())
            }
            .accessibilityLabel("Close cooking station")
            VStack(alignment: .leading, spacing: 3) {
                MiseStationCaption("Cooking station")
                Text(phase.title).font(MiseType.strong(17))
            }
            Spacer()
            HStack(spacing: 4) {
                ForEach(1...4, id: \.self) { step in
                    Capsule()
                        .fill(step <= phase.step ? MiseInk.blue : MiseInk.edge)
                        .frame(width: step == phase.step ? 18 : 6, height: 5)
                }
            }
            .accessibilityLabel("Step \(phase.step) of 4")
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
        .padding(.vertical, 7)
        .background(MiseInk.canvas)
    }
}

struct MisePreparationHero: View {
    let recipe: EmberRecipe
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { proxy in
                MiseRecipePhoto(recipe: recipe)
                    .frame(width: proxy.size.width, height: proxy.size.height).clipped()
            }
            LinearGradient(colors: [.clear, .black.opacity(0.20), .black.opacity(0.90)], startPoint: .top, endPoint: .bottom)
            VStack(alignment: .leading, spacing: 5) {
                HStack(spacing: 6) {
                    Circle().fill(MiseInk.blue).frame(width: 5, height: 5)
                    Text(recipe.method.rawValue.uppercased())
                        .font(MiseType.mono(10)).tracking(1.3).foregroundStyle(MiseInk.blue)
                }
                Text(recipe.name.uppercased())
                    .font(MiseType.display(36))
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)
                    .foregroundStyle(.white)
            }
            .padding(16)
        }
        .frame(height: 182)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
    }
}

enum MisePrepField: String, Identifiable {
    case marinade = "Marinade"
    case spice = "Seasoning"
    case aging = "Conditioning"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .marinade: "drop"
        case .spice: "leaf"
        case .aging: "clock"
        }
    }

    var description: String {
        switch self {
        case .marinade: "Choose the base flavor for this cut."
        case .spice: "Choose a finish to complement the marinade."
        case .aging: "Choose how to condition the meat before cooking."
        }
    }
}

struct MisePrepOptionLine: View {
    let field: MisePrepField
    let value: String
    let tap: () -> Void

    var body: some View {
        Button(action: tap) {
            HStack(spacing: 13) {
                Image(systemName: field.icon)
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(MiseInk.blue)
                    .frame(width: 32, height: 38)
                VStack(alignment: .leading, spacing: 3) {
                    MiseStationCaption(field.rawValue)
                    Text(value)
                        .font(MiseType.strong(16))
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(MiseInk.text)
                }
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(MiseInk.muted)
            }
            .contentShape(Rectangle())
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("station.prep.\(field.rawValue)")
    }
}

struct MisePrepPicker: View {
    let field: MisePrepField
    let options: [String]
    let selection: String
    let detail: (String) -> String?
    let choose: (String) -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                HStack {
                    Text(field.rawValue.uppercased()).font(MiseType.display(35))
                    Spacer()
                    Button { dismiss() } label: {
                        Image(systemName: "xmark").frame(width: 36, height: 36)
                            .background(MiseInk.panel, in: Circle())
                    }
                    .accessibilityLabel("Close options")
                }
                Text(field.description).font(MiseType.body(15)).foregroundStyle(MiseInk.muted)
                VStack(spacing: 6) {
                    ForEach(options, id: \.self) { option in
                        Button {
                            choose(option)
                            dismiss()
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(option).font(MiseType.strong(16))
                                    if let note = detail(option) {
                                        Text(note).font(MiseType.body(14)).foregroundStyle(MiseInk.muted)
                                    }
                                }
                                .multilineTextAlignment(.leading)
                                Spacer()
                                Image(systemName: option == selection ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(option == selection ? MiseInk.blue : MiseInk.muted)
                            }
                            .padding(14)
                            .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(option == selection ? .isSelected : [])
                    }
                }
            }
            .padding(20)
        }
        .foregroundStyle(MiseInk.text)
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(MiseInk.canvas)
        .preferredColorScheme(.dark)
    }
}

struct MiseSurfaceRail: View {
    let side: String
    let exposure: Double
    let description: String
    let active: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 5) {
                Circle().fill(active ? MiseInk.blue : MiseInk.muted.opacity(0.3)).frame(width: 5, height: 5)
                Text(side).font(MiseType.mono(10)).foregroundStyle(MiseInk.muted)
                Spacer(minLength: 3)
                Text(description).font(MiseType.strong(13)).foregroundStyle(MiseInk.text)
            }
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(MiseInk.raised)
                    Capsule().fill(exposure > 1.17 ? Color(red: 0.90, green: 0.60, blue: 0.34) : MiseInk.blue)
                        .frame(width: proxy.size.width * min(1, max(0, exposure / 1.15)))
                }
            }
            .frame(height: 5)
        }
        .accessibilityElement(children: .combine)
    }
}
