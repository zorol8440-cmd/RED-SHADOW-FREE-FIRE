import SwiftUI

struct AimTrainerView: View {
    @AppStorage("rs_sessions") private var sessions = 0
    @AppStorage("rs_hits") private var totalHits = 0
    @AppStorage("rs_attempts") private var totalAttempts = 0

    @State private var isRunning = false
    @State private var targetVisible = false
    @State private var score = 0
    @State private var attempts = 0
    @State private var targetX: CGFloat = 0
    @State private var targetY: CGFloat = 0
    @State private var startedAt: Date?

    private let red = Color(red: 0.94, green: 0.18, blue: 0.23)

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.052).ignoresSafeArea()
            VStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("AIM TRAINER")
                        .font(.system(size: 20, weight: .black, design: .rounded))
                        .tracking(1.5).foregroundStyle(.white)
                    Text("Standalone reaction and target practice")
                        .font(.system(size: 11)).foregroundStyle(.white.opacity(0.48))
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack {
                    metric("SCORE", "\(score)")
                    Spacer()
                    metric("ATTEMPTS", "\(attempts)")
                    Spacer()
                    metric("HIT RATE", "\(attempts == 0 ? 0 : score * 100 / attempts)%")
                }
                .padding(15)
                .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 16))

                GeometryReader { proxy in
                    ZStack {
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color(red: 0.075, green: 0.08, blue: 0.10))
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(.white.opacity(0.07), lineWidth: 1)

                        ForEach(1..<5) { i in
                            Path { path in
                                let x = proxy.size.width * CGFloat(i) / 5
                                path.move(to: CGPoint(x: x, y: 0))
                                path.addLine(to: CGPoint(x: x, y: proxy.size.height))
                                let y = proxy.size.height * CGFloat(i) / 5
                                path.move(to: CGPoint(x: 0, y: y))
                                path.addLine(to: CGPoint(x: proxy.size.width, y: y))
                            }
                            .stroke(.white.opacity(0.035), lineWidth: 1)
                        }

                        if targetVisible {
                            Button {
                                hitTarget(in: proxy.size)
                            } label: {
                                ZStack {
                                    Circle().stroke(red.opacity(0.35), lineWidth: 2).frame(width: 58, height: 58)
                                    Circle().fill(red).frame(width: 15, height: 15)
                                    Circle().stroke(.white, lineWidth: 1).frame(width: 27, height: 27)
                                }
                                .shadow(color: red.opacity(0.35), radius: 12)
                            }
                            .buttonStyle(.plain)
                            .position(x: targetX, y: targetY)
                        } else {
                            VStack(spacing: 9) {
                                Image(systemName: "scope").font(.system(size: 30, weight: .light))
                                    .foregroundStyle(red)
                                Text(isRunning ? "TARGET MISSED" : "READY WHEN YOU ARE")
                                    .font(.system(size: 10, weight: .heavy)).tracking(1.4)
                                    .foregroundStyle(.white.opacity(0.55))
                            }
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .contentShape(Rectangle())
                    .onTapGesture {
                        if isRunning && targetVisible {
                            missTarget()
                        }
                    }
                }
                .frame(height: 330)

                Button(action: startOrRestart) {
                    Text(isRunning ? "RESTART SESSION" : "START TRAINING")
                        .font(.system(size: 11, weight: .black)).tracking(1.2)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity).padding(.vertical, 16)
                        .background(red, in: Capsule())
                }

                Text("Tap the target as quickly as possible. This exercise runs entirely inside RED SHADOW.")
                    .font(.system(size: 10)).foregroundStyle(.white.opacity(0.38))
                    .multilineTextAlignment(.center)
                Spacer(minLength: 0)
            }
            .padding(20)
        }
    }

    private func metric(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title).font(.system(size: 8, weight: .heavy)).tracking(1)
                .foregroundStyle(.white.opacity(0.4))
            Text(value).font(.system(size: 19, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
    }

    private func startOrRestart() {
        if isRunning {
            finishSession()
        }
        score = 0
        attempts = 0
        isRunning = true
        startedAt = Date()
        placeTarget(in: CGSize(width: 300, height: 300))
    }

    private func placeTarget(in size: CGSize) {
        targetX = CGFloat.random(in: 42...max(43, size.width - 42))
        targetY = CGFloat.random(in: 42...max(43, size.height - 42))
        targetVisible = true
    }

    private func hitTarget(in size: CGSize) {
        guard isRunning && targetVisible else { return }
        score += 1
        attempts += 1
        placeTarget(in: size)
    }

    private func missTarget() {
        guard isRunning && targetVisible else { return }
        attempts += 1
        targetVisible = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
            if isRunning {
                placeTarget(in: CGSize(width: 300, height: 300))
            }
        }
    }

    private func finishSession() {
        sessions += 1
        totalHits += score
        totalAttempts += attempts
        isRunning = false
        targetVisible = false
    }
}
