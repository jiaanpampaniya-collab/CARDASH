import SwiftUI
import UIKit

@main
struct CarDashApp: App {
    @UIApplicationDelegateAdaptor(CarDashAppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

final class CarDashAppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(
            name: "CarDash CarPlay",
            sessionRole: connectingSceneSession.role
        )
        if connectingSceneSession.role == .carTemplateApplication {
            configuration.delegateClass = CarDashCarPlaySceneDelegate.self
        }
        return configuration
    }
}
