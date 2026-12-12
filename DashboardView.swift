import SwiftUI

struct DashboardView: View {
    @AppStorage("rs_sessions") private var sessions = 0
    @AppStorage("rs_hits") private var hits = 0
    @AppStorage("rs_attempts") private var attempts = 0

    private let red = Color(red: 0.94, green: 0.18, blue: 0.23)

    private var accuracy: Int {
        attempts == 0 ? 0 : Int((Double(hits) / Double(attempts) * 100).rounded())
    }

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.052).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 23) {
                    header
                    hero
                    stats
                    tools
                    disclaimer
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 30)
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("RED SHADOW")
                    .font(.system(size: 19, weight: .black, design: .rounded))
                    .tracking(2.2)
                    .foregroundStyle(.white)
                Text("FREE FIRE EDITION")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(2.4)
                    .foregroundStyle(red)
            }
            Spacer()
            Image(systemName: "person.crop.circle")
                .font(.system(size: 26, weight: .light))
                .foregroundStyle(.white.opacity(0.8))
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 7) {
                Circle().fill(red).frame(width: 6, height: 6)
                Text("TRAINING COMPANION")
                    .font(.system(size: 9, weight: .heavy))
                    .tracking(1.8)
                    .foregroundStyle(.white.opacity(0.62))
            }

            Text("OWN YOUR\nPRECISION.")
                .font(.system(size: 32, weight: .black, design: .rounded))
                .tracking(-0.8)
                .foregroundStyle(.white)

            Text("Practice your reaction. Improve your consistency.")
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.white.opacity(0.55))

            HStack(spacing: 8) {
                Image(systemName: "scope")
                Text("START AIM TRAINING")
                    .font(.system(size: 9, weight: .black))
                    .tracking(1)
            }
            .font(.system(size: 12, weight: .bold))
            .foregroundStyle(.white)
            .padding(.horizontal, 15)
            .padding(.vertical, 12)
            .background(red, in: Capsule())
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 25)
                .fill(LinearGradient(
                    colors: [Color(red: 0.22, green: 0.065, blue: 0.085),
                             Color(red: 0.085, green: 0.075, blue: 0.095),
                             Color(red: 0.07, green: 0.075, blue: 0.09)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
                .overlay(alignment: .topTrailing) {
                    Circle().fill(red.opacity(0.14)).frame(width: 155, height: 155)
                        .blur(radius: 35).offset(x: 30, y: -35)
                }
        }
        .overlay(RoundedRectangle(cornerRadius: 25).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private var stats: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("YOUR PROGRESS", trailing: "LOCAL STATS")
            HStack(spacing: 10) {
                StatCard(title: "SESSIONS", value: "\(sessions)", icon: "target")
                StatCard(title: "ACCURACY", value: "\(accuracy)%", icon: "scope")
                StatCard(title: "HITS", value: "\(hits)", icon: "checkmark")
            }
        }
    }

    private var tools: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("QUICK ACCESS", trailing: "TRAINING TOOLS")
            VStack(spacing: 9) {
                ToolCard(icon: "scope", title: "Aim Trainer", subtitle: "Reaction and target practice")
                ToolCard(icon: "slider.horizontal.3", title: "Sensitivity Notes", subtitle: "Save your preferred settings")
                ToolCard(icon: "chart.bar.xaxis", title: "Training Statistics", subtitle: "Sessions and accuracy saved locally")
            }
        }
    }

    private var disclaimer: some View {
        Text("Independent training app. Not affiliated with or endorsed by Garena. Does not interact with or modify Free Fire.")
            .font(.system(size: 9))
            .foregroundStyle(.white.opacity(0.32))
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.top, 3)
    }

    private func sectionTitle(_ title: String, trailing: String) -> some View {
        HStack {
            Text(title).font(.system(size: 11, weight: .heavy)).tracking(1.4)
                .foregroundStyle(.white.opacity(0.9))
            Spacer()
            Text(trailing).font(.system(size: 8, weight: .bold)).tracking(1)
                .foregroundStyle(.white.opacity(0.34))
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 11) {
            Image(systemName: icon).font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color.red)
            Text(value).font(.system(size: 22, weight: .black, design: .rounded))
                .foregroundStyle(.white)
            Text(title).font(.system(size: 8, weight: .heavy)).tracking(1)
                .foregroundStyle(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(13)
        .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.06), lineWidth: 1))
    }
}

private struct ToolCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: icon).font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.red)
                .frame(width: 42, height: 42)
                .background(Color.red.opacity(0.11), in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 12, weight: .bold)).foregroundStyle(.white)
                Text(subtitle).font(.system(size: 9, weight: .medium))
                    .foregroundStyle(.white.opacity(0.43))
            }
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white.opacity(0.28))
        }
        .padding(12)
        .background(Color.white.opacity(0.035), in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.055), lineWidth: 1))
    }
}
