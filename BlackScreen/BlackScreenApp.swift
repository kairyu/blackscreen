import SwiftUI
import UIKit

// UIKit app lifecycle so the window's root view controller is ours. On iPhone,
// iOS asks the root view controller which orientations it supports, and
// SwiftUI's own controller always answers "all but upside down". That kept the
// app in portrait when an unfolded iPhone Duo was turned upside down.

// The scene delegate is declared in Info.plist (UISceneConfigurations in project.yml).
@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    private var sceneObserver: NSObjectProtocol?

    // Builds up to 1.0 (5) used SwiftUI's App lifecycle. After an update, iOS
    // restores the scene session saved by those builds, and that session names
    // SwiftUI's scene delegate, which no longer exists, so the app showed no
    // window. Attach our SceneDelegate to any scene that arrives without it.
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        sceneObserver = NotificationCenter.default.addObserver(
            forName: UIScene.willConnectNotification, object: nil, queue: nil
        ) { note in
            guard let scene = note.object as? UIWindowScene else { return }
            if !(scene.delegate is SceneDelegate) {
                let delegate = SceneDelegate()
                scene.delegate = delegate
                delegate.attach(to: scene)
            }
        }
        return true
    }

    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let config = UISceneConfiguration(name: "Default", sessionRole: connectingSceneSession.role)
        config.delegateClass = SceneDelegate.self
        return config
    }
}

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        attach(to: windowScene)
    }

    func attach(to windowScene: UIWindowScene) {
        guard window == nil else { return }
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = RootHostingController(rootView: RootView())
        window.makeKeyAndVisible()
        self.window = window
    }

    // Keep the screen awake only while the app is in front.
    func sceneDidBecomeActive(_ scene: UIScene) {
        UIApplication.shared.isIdleTimerDisabled = true
    }

    func sceneWillResignActive(_ scene: UIScene) {
        UIApplication.shared.isIdleTimerDisabled = false
    }
}

/// Accepts every orientation and lets iOS decide, so the app turns the same way
/// as other apps (for example Safari): iOS removes upside-down where the device
/// doesn't support it, such as Face ID iPhones and a folded iPhone Duo.
final class RootHostingController: UIHostingController<RootView> {
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .all }

    override var prefersStatusBarHidden: Bool { true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .all }

}

struct RootView: View {
    #if DEBUG
    // For App Store screenshots: launch with -ShowDoneScreen to skip the exit gesture.
    @State private var isWiping = !ProcessInfo.processInfo.arguments.contains("-ShowDoneScreen")
    #else
    @State private var isWiping = true
    #endif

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
    }
}
