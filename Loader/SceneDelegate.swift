//
//  SceneDelegate.swift
//  Loader
//
//  Created by samara on 9.03.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
	var window: UIWindow?

	func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
		guard let windowScene = scene as? UIWindowScene else { return }
		
		let window = UIWindow(windowScene: windowScene)
		let controller = LRTabbarController()
		
		#if os(iOS)
		UITableViewCell.appearance().backgroundColor = .tertiarySystemGroupedBackground
		UITableView.appearance().backgroundColor = .secondarySystemGroupedBackground
		#endif
		
		window.tintColor = UIColor(red: 0.6, green: 0.2, blue: 0.8, alpha: 1.0)
		window.rootViewController = controller
		window.makeKeyAndVisible()
		self.window = window
	}
}

