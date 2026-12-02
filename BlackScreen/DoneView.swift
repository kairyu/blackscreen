import SwiftUI

/// Shown after the exit gesture. iOS apps can't quit themselves,
/// so offer another round or tell the user how to leave.
struct DoneView: View {
    let onWipeAgain: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Text("Wipe mode off")
                .font(.title2.weight(.semibold))
            Button("Wipe Again", action: onWipeAgain)
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundStyle(.black)
            Spacer()
            Text("To block the Home gesture and buttons too, use Guided Access: Settings > Accessibility > Guided Access.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
                .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
        .foregroundStyle(.white)
        .preferredColorScheme(.dark)
    }
}
