import SwiftUI
import CoreText

enum MiseInk {
    static let canvas = Color(red: 0.090, green: 0.098, blue: 0.109)
    static let panel = Color(red: 0.131, green: 0.143, blue: 0.154)
    static let raised = Color(red: 0.173, green: 0.187, blue: 0.199)
    static let edge = Color.white.opacity(0.11)
    static let text = Color(red: 0.963, green: 0.955, blue: 0.936)
    static let muted = Color(red: 0.664, green: 0.680, blue: 0.690)
    static let blue = Color(red: 0.648, green: 0.843, blue: 0.965)
    static let gold = Color(red: 0.944, green: 0.755, blue: 0.495)
}

enum MiseType {
    static func register() {
        for name in ["Barlow-Regular", "Barlow-SemiBold", "Barlow-Bold", "BarlowCondensed-Bold", "IBMPlexMono-Medium"] {
            if let url = Bundle.main.url(forResource: name, withExtension: "ttf") {
                CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
            }
        }
    }

    static func display(_ size: CGFloat) -> Font { .custom("BarlowCondensed-Bold", size: size, relativeTo: .title) }
    static func body(_ size: CGFloat) -> Font { .custom("Barlow-Regular", size: size, relativeTo: .body) }
    static func strong(_ size: CGFloat) -> Font { .custom("Barlow-SemiBold", size: size, relativeTo: .body) }
    static func bold(_ size: CGFloat) -> Font { .custom("Barlow-Bold", size: size, relativeTo: .headline) }
    static func mono(_ size: CGFloat) -> Font { .custom("IBMPlexMono-Medium", size: size, relativeTo: .caption) }
}

enum MiseUnits {
    static func temperature(_ celsius: Int, fahrenheit: Bool) -> String {
        fahrenheit ? "\(Int((Double(celsius) * 1.8 + 32).rounded()))°F" : "\(celsius)°C"
    }
}

enum MiseFeedback {
    static func tap() {
        guard UserDefaults.standard.object(forKey: "mise.haptics") as? Bool ?? true else { return }
        UISelectionFeedbackGenerator().selectionChanged()
    }
}

struct MiseGrillMark: Shape {
    func path(in rect: CGRect) -> Path {
        let scale = min(rect.width, rect.height) / 40
        var p = Path()
        p.move(to: CGPoint(x: 4, y: 29))
        p.addQuadCurve(to: CGPoint(x: 6, y: 23), control: CGPoint(x: 3, y: 27))
        p.addLine(to: CGPoint(x: 15, y: 7))
        p.addQuadCurve(to: CGPoint(x: 20, y: 6), control: CGPoint(x: 17, y: 4))
        p.addLine(to: CGPoint(x: 11, y: 25))
        p.addQuadCurve(to: CGPoint(x: 7, y: 31), control: CGPoint(x: 9, y: 30))
        p.closeSubpath()
        p.move(to: CGPoint(x: 11, y: 33))
        p.addLine(to: CGPoint(x: 24, y: 7))
        p.addQuadCurve(to: CGPoint(x: 30, y: 6), control: CGPoint(x: 26, y: 4))
        p.addLine(to: CGPoint(x: 17, y: 32))
        p.addQuadCurve(to: CGPoint(x: 11, y: 33), control: CGPoint(x: 15, y: 36))
        p.closeSubpath()
        p.move(to: CGPoint(x: 22, y: 33))
        p.addLine(to: CGPoint(x: 33, y: 11))
        p.addQuadCurve(to: CGPoint(x: 35, y: 19), control: CGPoint(x: 38, y: 13))
        p.addLine(to: CGPoint(x: 29, y: 30))
        p.addQuadCurve(to: CGPoint(x: 22, y: 33), control: CGPoint(x: 27, y: 34))
        p.closeSubpath()
        return p.applying(CGAffineTransform(scaleX: scale, y: scale))
    }
}

struct MiseBrand: View {
    var size: CGFloat = 32
    var body: some View {
        HStack(spacing: size * 0.08) {
            MiseGrillMark().fill(MiseInk.blue).frame(width: size, height: size)
            Text("Mise").font(MiseType.display(size * 1.1)).tracking(-0.9).foregroundStyle(MiseInk.text)
        }.accessibilityElement(children: .ignore).accessibilityLabel("Mise")
    }
}

struct MiseTag: View {
    let title: String
    var color: Color = MiseInk.blue
    var body: some View {
        Text(title.uppercased()).font(MiseType.mono(10)).tracking(1.0).foregroundStyle(color)
    }
}

struct MiseSectionTitle: View {
    let title: String
    var actionTitle: String?
    var action: (() -> Void)?
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title).font(MiseType.display(28)).foregroundStyle(MiseInk.text)
            Spacer()
            if let actionTitle, let action {
                Button(action: action) {
                    HStack(spacing: 5) { Text(actionTitle); Image(systemName: "arrow.up.right").font(.system(size: 10, weight: .semibold)) }
                        .font(MiseType.strong(13)).foregroundStyle(MiseInk.blue).padding(.vertical, 8)
                }.buttonStyle(.plain)
            }
        }
    }
}

struct MiseCircleButton: View {
    let symbol: String
    let label: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: symbol).font(.system(size: 17, weight: .medium))
                .foregroundStyle(MiseInk.text).frame(width: 42, height: 42)
                .background(MiseInk.panel, in: Circle()).overlay(Circle().strokeBorder(MiseInk.edge, lineWidth: 1))
        }.buttonStyle(.plain).accessibilityLabel(label)
    }
}

struct MisePhoto: View {
    let asset: String
    var body: some View {
        GeometryReader { geo in
            Image(asset).resizable().scaledToFill().frame(width: geo.size.width, height: geo.size.height).clipped()
        }.accessibilityHidden(true)
    }
}

extension EmberProtein {
    var miseAsset: String {
        switch self {
        case .beef: "Beef"
        case .pork: "Pork"
        case .lamb: "Lamb"
        case .poultry: "Poultry"
        }
    }
}

struct MiseSolidButton: View {
    let title: String
    var symbol = "arrow.right"
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text(title).font(MiseType.bold(16))
                Spacer()
                Image(systemName: symbol).font(.system(size: 15, weight: .bold))
            }.foregroundStyle(MiseInk.canvas).padding(.horizontal, 18).frame(minHeight: 50)
                .background(MiseInk.blue, in: RoundedRectangle(cornerRadius: 13))
        }.buttonStyle(.plain)
    }
}

struct MiseSheetHeader: View {
    let title: String
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        HStack {
            Text(title).font(MiseType.display(36))
            Spacer()
            MiseCircleButton(symbol: "xmark", label: "Close") { dismiss() }
        }.foregroundStyle(MiseInk.text)
    }
}

extension View {
    func misePanel(_ radius: CGFloat = 16) -> some View {
        background(MiseInk.panel, in: RoundedRectangle(cornerRadius: radius))
            .overlay(RoundedRectangle(cornerRadius: radius).strokeBorder(MiseInk.edge, lineWidth: 1))
    }
}

struct MiseRecipePhoto: View {
    let recipe: EmberRecipe

    private var photograph: String {
        if recipe.id == "cast-iron-ribeye" { return "RibeyeHero" }
        let name = recipe.id
        if ["skewer", "souvlaki", "kebab", "shish", "satay", "mtsvadi", "joojeh"].contains(where: name.contains) {
            return recipe.protein.miseAsset + "Skewers"
        }
        if recipe.method == .braise { return recipe.protein.miseAsset + "Braise" }
        if recipe.method == .smoke || (.roast == recipe.method && (recipe.protein == .lamb || recipe.protein == .poultry)) || (name.contains("ribs") && recipe.protein == .pork) {
            return recipe.protein.miseAsset + "Roast"
        }
        return recipe.protein.miseAsset + "Plate"
    }

    var body: some View { MisePhoto(asset: photograph) }
}
