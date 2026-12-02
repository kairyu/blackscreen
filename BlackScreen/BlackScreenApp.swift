import SwiftUI

@main
struct BlackScreenApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    @State private var isWiping = true
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        Group {
            if isWiping {
                WipeView { isWiping = false }
            } else {
                DoneView { isWiping = true }
            }
        }
        .statusBarHidden(true)
        .persistentSystemOverlays(.hidden)
        .onChange(of: scenePhase, initial: true) { _, phase in
            // Keep the screen awake only while the app is in front.
            UIApplication.shared.isIdleTimerDisabled = (phase == .active)
        }
    }
}
