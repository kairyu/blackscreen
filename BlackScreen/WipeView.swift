import SwiftUI
import UIKit

/// Exit gesture: two fingers held still for this long.
/// A wiping cloth moves, so it fails the stillness check.
enum ExitGesture {
    static let touches = 2
    static let duration: TimeInterval = 3
    static let allowableMovement: CGFloat = 20
}

/// Full-screen pure black. Swallows every touch except the exit gesture.
struct WipeView: View {
    let onExit: () -> Void
    @State private var showHint = true

    var body: some View {
        ZStack {
            TouchSink(onExit: onExit)
            if showHint {
                Text("Hold two fingers still for \(Int(ExitGesture.duration)) seconds to exit")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.5))
                    .multilineTextAlignment(.center)
                    .padding()
                    .allowsHitTesting(false)
                    .transition(.opacity)
            }
        }
        .background(Color.black)
        .ignoresSafeArea()
        // Swiping from an edge needs a second swipe before iOS acts on it.
        .defersSystemGestures(on: .all)
        .task {
            #if DEBUG
            // For App Store screenshots: launch with -KeepHint to keep the hint on screen.
            if ProcessInfo.processInfo.arguments.contains("-KeepHint") { return }
            #endif
            try? await Task.sleep(for: .seconds(4))
            withAnimation(.easeOut(duration: 1)) { showHint = false }
        }
    }
}

/// A black UIView that absorbs all touches and recognizes the exit gesture.
private struct TouchSink: UIViewRepresentable {
    let onExit: () -> Void

    func makeCoordinator() -> Coordinator { Coordinator(onExit: onExit) }

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .black
        view.isMultipleTouchEnabled = true
        let press = UILongPressGestureRecognizer(
            target: context.coordinator, action: #selector(Coordinator.handle(_:)))
        press.numberOfTouchesRequired = ExitGesture.touches
        press.minimumPressDuration = ExitGesture.duration
        press.allowableMovement = ExitGesture.allowableMovement
        view.addGestureRecognizer(press)
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        context.coordinator.onExit = onExit
    }

    final class Coordinator: NSObject {
        var onExit: () -> Void
        init(onExit: @escaping () -> Void) { self.onExit = onExit }

        @objc func handle(_ gesture: UILongPressGestureRecognizer) {
            guard gesture.state == .began else { return }
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            onExit()
        }
    }
}
