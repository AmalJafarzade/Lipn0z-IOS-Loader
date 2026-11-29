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
		window.overrideUserInterfaceStyle = .dark

		let navBarAppearance = UINavigationBarAppearance()
		navBarAppearance.configureWithOpaqueBackground()
		navBarAppearance.backgroundColor = LipnozTheme.darkBg
		navBarAppearance.titleTextAttributes = [
			.foregroundColor: LipnozTheme.accentPurple,
			.font: UIFont.systemFont(ofSize: 17, weight: .semibold)
		]
		navBarAppearance.largeTitleTextAttributes = [
			.foregroundColor: LipnozTheme.accentPurple,
			.font: UIFont.systemFont(ofSize: 34, weight: .bold)
		]
		UINavigationBar.appearance().standardAppearance = navBarAppearance
		UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
		UINavigationBar.appearance().compactAppearance = navBarAppearance
		UINavigationBar.appearance().tintColor = LipnozTheme.accentPurple

		let tabBarAppearance = UITabBarAppearance()
		tabBarAppearance.configureWithOpaqueBackground()
		tabBarAppearance.backgroundColor = LipnozTheme.darkBg.withAlphaComponent(0.95)
		UITabBar.appearance().standardAppearance = tabBarAppearance
		UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance

		UITableViewCell.appearance().backgroundColor = LipnozTheme.cardBg
		UITableView.appearance().backgroundColor = LipnozTheme.darkBg
		UITableView.appearance().separatorColor = LipnozTheme.accentPurple.withAlphaComponent(0.15)
		#endif

		window.tintColor = LipnozTheme.accentPurple
		window.rootViewController = controller
		window.makeKeyAndVisible()
		self.window = window
	}
}

