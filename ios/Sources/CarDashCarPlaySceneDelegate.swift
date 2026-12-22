import CarPlay
import UIKit

/// CarPlay template entry point. This scene is activated only on vehicles
/// and builds where Apple has granted the app an appropriate CarPlay entitlement.
final class CarDashCarPlaySceneDelegate: UIResponder, CPTemplateApplicationSceneDelegate {
    private var interfaceController: CPInterfaceController?

    func templateApplicationScene(
        _ templateApplicationScene: CPTemplateApplicationScene,
        didConnect interfaceController: CPInterfaceController
    ) {
        self.interfaceController = interfaceController
        interfaceController.setRootTemplate(makeHomeTemplate(), animated: true)
    }

    func templateApplicationScene(
        _ templateApplicationScene: CPTemplateApplicationScene,
        didDisconnectInterfaceController interfaceController: CPInterfaceController
    ) {
        self.interfaceController = nil
    }

    private func makeHomeTemplate() -> CPTemplate {
        let tripItem = CPListItem(text: "Trip tracking", detailText: "Start and review trips")
        tripItem.handler = { [weak self] _, completion in
            if let self {
                self.interfaceController?.pushTemplate(self.makeTripTemplate(), animated: true)
            }
            completion()
        }

        let statusItem = CPListItem(text: "CarDash status", detailText: "CarPlay template connection active")
        statusItem.isEnabled = false

        let section = CPListSection(items: [tripItem, statusItem])
        let template = CPListTemplate(title: "CarDash", sections: [section])
        template.tabTitle = "CarDash"
        template.tabImage = UIImage(systemName: "car.side")
        return template
    }

    private func makeTripTemplate() -> CPTemplate {
        let info = CPListItem(text: "Trip tracking", detailText: "GPS trip recording will be added after entitlement and device testing")
        info.isEnabled = false
        let back = CPListItem(text: "Back to CarDash", detailText: nil)
        back.handler = { [weak self] _, completion in
            if let self { self.interfaceController?.popTemplate(animated: true) }
            completion()
        }
        return CPListTemplate(title: "Trip tracking", sections: [CPListSection(items: [info, back])])
    }
}
