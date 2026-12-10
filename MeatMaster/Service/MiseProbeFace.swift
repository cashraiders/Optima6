import SwiftUI

struct MiseProbeFace: View {
    let run: MiseThermalRun
    let fahrenheit: Bool
    let resting: Bool

    private var reading: String {
        if resting { return String(format: "%.1f", run.restTime) }
        return MiseUnits.temperature(Int(run.core.rounded()), fahrenheit: fahrenheit)
    }

    private var fraction: Double {
        resting ? run.restFraction : min(1, max(0, (run.core - 20) / max(1, run.target + 6 - 20)))
    }

    private var marker: Double {
        resting ? run.idealRestFraction : (run.pullTemperature - 20) / max(1, run.target + 6 - 20)
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                HStack(spacing: 6) {
                    Circle().fill(MiseInk.blue).frame(width: 6, height: 6)
                    Text(resting ? "REST TIMER" : "CORE PROBE")
                }
                Spacer()
                Text(resting ? "OFF HEAT" : String(format: "%02d:%02d", Int(run.elapsed) / 60, Int(run.elapsed) % 60))
            }
            .font(MiseType.mono(10))
            .tracking(0.9)
            .foregroundStyle(MiseInk.blue)
            .padding(.horizontal, 16)
            .padding(.top, 14)

            ZStack {
                Canvas { context, size in
                    let center = CGPoint(x: size.width / 2, y: size.height * 0.64)
                    let radius = min(size.width * 0.33, size.height * 0.52)
                    drawDial(context: &context, center: center, radius: radius)
                }
                VStack(spacing: -3) {
                    Text(reading)
                        .font(MiseType.display(62))
                        .monospacedDigit()
                        .minimumScaleFactor(0.7)
                        .foregroundStyle(MiseInk.text)
                    Text(resting ? "SECONDS" : "INTERNAL").font(MiseType.mono(9))
                        .tracking(1.3).foregroundStyle(MiseInk.muted)
                }
                .offset(y: 12)
            }
            .frame(height: 154)

            HStack(spacing: 8) {
                Image(systemName: resting ? "timer" : "scope")
                if resting {
                    Text(String(format: "Plate at %.1f–%.1f s", run.restTarget, run.restTarget + 2))
                } else {
                    Text("Pull at \(MiseUnits.temperature(Int(run.pullTemperature), fahrenheit: fahrenheit))")
                }
            }
            .font(MiseType.strong(14))
            .foregroundStyle(MiseInk.blue)
            .padding(.bottom, 14)
        }
        .background(MiseInk.panel, in: RoundedRectangle(cornerRadius: 18))
        .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(MiseInk.edge, lineWidth: 0.65) }
        .accessibilityElement(children: .combine)
    }

    private func drawDial(context: inout GraphicsContext, center: CGPoint, radius: CGFloat) {
        let span = 246.0
        let start = 147.0
        func point(_ angle: Double, _ r: CGFloat) -> CGPoint {
            let rad = angle * .pi / 180
            return CGPoint(x: center.x + cos(rad) * r, y: center.y + sin(rad) * r)
        }
        func stroke(_ from: Double, _ to: Double, _ color: Color, _ width: CGFloat) {
            var path = Path()
            path.addArc(center: center, radius: radius, startAngle: .degrees(from), endAngle: .degrees(to), clockwise: false)
            context.stroke(path, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round))
        }
        stroke(start, start + span, MiseInk.raised, 8)
        if resting {
            let begin = start + marker * span
            let end = start + min(1, (run.restTarget + 2) / (run.restTarget * 1.65)) * span
            stroke(begin, end, MiseInk.blue.opacity(0.46), 8)
        }
        if fraction > 0.001 { stroke(start, start + span * fraction, MiseInk.blue, 7) }
        for tick in 0...40 {
            let angle = start + Double(tick) / 40 * span
            var mark = Path()
            mark.move(to: point(angle, radius - 10))
            mark.addLine(to: point(angle, radius - (tick.isMultiple(of: 5) ? 17 : 13)))
            context.stroke(mark, with: .color(MiseInk.muted.opacity(0.62)), lineWidth: 0.9)
        }
        var mark = Path()
        let angle = start + marker * span
        mark.move(to: point(angle, radius - 5))
        mark.addLine(to: point(angle, radius + 7))
        context.stroke(mark, with: .color(.white), style: StrokeStyle(lineWidth: 2, lineCap: .round))
    }
}
