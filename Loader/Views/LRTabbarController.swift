//
//  TabbarController.swift
//  Loader
//
//  Created by samara on 9.03.2025.
//

import UIKit
import SwiftUI

class LRTabbarController: UITabBarController {
	override func viewDidLoad() {
		super.viewDidLoad()
		self._setupTabs()
		self._applyTheme()
	}

	private func _applyTheme() {
		tabBar.unselectedItemTintColor = LipnozTheme.accentPurple.withAlphaComponent(0.4)
		LipnozTheme.applyGlowEffect(to: tabBar, color: LipnozTheme.deepPurple, radius: 20, opacity: 0.4)
	}

	private func _setupTabs() {
		#if os(iOS)
		tabBar.scrollEdgeAppearance = UITabBarAppearance()
		#endif

		let sources = self._createNavigation(
			with: "Lipn0z",
			using: UIImage(systemName: "drop.fill"),
			controller: LRBootstrapViewController()
		)

		let apps = self._createNavigation(
			with: .localized("Settings"),
			using: UIImage(systemName: "gearshape.fill"),
			controller: LRSettingsViewController()
		)
		
		self.setViewControllers([
			sources,
			apps,
		], animated: false)
	}
	
	private func _createNavigation(
		with title: String,
		using image: UIImage?,
		controller: UIViewController
	) -> UINavigationController {
		let nav = UINavigationController(rootViewController: controller)
		nav.tabBarItem.title = title
		nav.tabBarItem.image = image
		nav.viewControllers.first?.navigationItem.title = title
		return nav
	}
}
