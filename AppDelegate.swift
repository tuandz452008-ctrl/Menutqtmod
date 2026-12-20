import UIKit
import TQTMod

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        let root = UIViewController()
        root.view.backgroundColor = UIColor(red: 0.07, green: 0.065, blue: 0.05, alpha: 1)
        let label = UILabel()
        label.text = "TQT MOD Framework Demo"
        label.textColor = .white
        label.textAlignment = .center
        label.frame = root.view.bounds
        label.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        root.view.addSubview(label)
        window.rootViewController = root
        window.makeKeyAndVisible()
        self.window = window

        // Framework initialization occurs from the host app on the main thread.
        DispatchQueue.main.async {
            TQTBootstrap.shared().install(in: window)
        }
        return true
    }
}
