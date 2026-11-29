import XCTest
import SwiftUI
import UIKit
@testable import Prompteur

/// Les écrans présentés (lecteur plein écran, feuilles) doivent s'ouvrir sans
/// planter. Sur Mac (app iPad), SwiftUI construit la vue présentée avant de lui
/// transmettre l'environnement de la fenêtre : sans injection explicite, la
/// lecture d'un texte plantait (« No Observable object of type … found »).
@MainActor
final class PresentationTests: XCTestCase {
    private var window: UIWindow?

    override func tearDown() async throws {
        window?.rootViewController?.dismiss(animated: false)
        window?.isHidden = true
        window = nil
    }

    private func freshDefaults() -> UserDefaults {
        let name = "tests-\(UUID().uuidString)"
        let d = UserDefaults(suiteName: name)!
        d.removePersistentDomain(forName: name)
        return d
    }

    /// Monte l'accueil comme `BobpromptApp`, avec des magasins jetables.
    private func mountRoot() async throws -> AppRouter {
        let router = AppRouter()
        let root = RootView()
            .environment(PurchaseManager.shared)
            .environment(ScriptStore(persistence: MemoryScriptPersistence([])))
            .environment(SettingsStore(defaults: freshDefaults()))
            .environment(router)
            .environment(RewardStore(defaults: freshDefaults()))
        let scene = try XCTUnwrap(UIApplication.shared.connectedScenes.first as? UIWindowScene)
        let w = UIWindow(windowScene: scene)
        w.rootViewController = UIHostingController(rootView: root)
        w.makeKeyAndVisible()
        window = w
        try await Task.sleep(for: .milliseconds(400))
        return router
    }

    private func presentedController() async throws -> UIViewController? {
        try await Task.sleep(for: .milliseconds(1200))
        return window?.rootViewController?.presentedViewController
    }

    func testOuvrirUnTexteEnPleinÉcran() async throws {
        for profile in [ReaderProfile.studio, .kids] {
            let router = try await mountRoot()
            router.reading = .init(script: SampleScripts.all[0], profile: profile)
            let presented = try await presentedController()
            XCTAssertNotNil(presented, "le lecteur doit être présenté (\(profile))")
            router.reading = nil
            try await tearDown()
        }
    }

    func testOuvrirLesFeuilles() async throws {
        for sheet in [AppRouter.Sheet.premium, .help, .create(.studio), .create(.kids)] {
            let router = try await mountRoot()
            router.sheet = sheet
            let presented = try await presentedController()
            XCTAssertNotNil(presented, "la feuille \(sheet.id) doit être présentée")
            router.sheet = nil
            try await tearDown()
        }
    }
}
