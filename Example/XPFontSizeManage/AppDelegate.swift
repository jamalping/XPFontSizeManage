//
//  AppDelegate.swift
//  XPFontSizeManage_Example
//

import UIKit
import XPThemeSize

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = UINavigationController(rootViewController: DemoViewController())
        window?.makeKeyAndVisible()
        XPThemeSizeManager.registerThemeModule()
        DemoDesignColorRegistry.installDesignColorProvider()
        if let window = window {
            XPThemeSizeAppearanceObserver.install(on: window)
        }
        return true
    }
}
