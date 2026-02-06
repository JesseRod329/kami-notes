import SwiftUI

struct AboutView: View {
    private var versionText: String {
        let shortVersion = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0.1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "Version \(shortVersion) (\(build))"
    }

    var body: some View {
        VStack(spacing: 14) {
            Image("KAMILogo")
                .resizable()
                .scaledToFit()
                .frame(width: 96, height: 96)
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                .shadow(color: .black.opacity(0.15), radius: 8, y: 4)

            Text("KAMI NOTES")
                .font(.title2.weight(.bold))

            Text("A notch-anchored sticky note with Markdown and Liquid Glass modes.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Text(versionText)
                .font(.callout)
                .foregroundStyle(.secondary)

            Link("Source on GitHub", destination: URL(string: "https://github.com/JesseRod329/kami-notes")!)
        }
        .padding(24)
    }
}
