//
//  AppDelegate.swift
//  NativePlayground
//
//  Created by Jinwoo Kim on 8/13/25.
//

#if !USE_SWIFTUI_APP

import UIKit

@main
final class AppDelegate : UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        printOffsets()
        return true
    }
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = connectingSceneSession.configuration.copy() as! UISceneConfiguration
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}

#endif
