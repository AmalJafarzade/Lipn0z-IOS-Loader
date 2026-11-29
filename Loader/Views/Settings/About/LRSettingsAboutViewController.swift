//
//  LRSettingsAboutViewController.swift
//  Loader
//
//  Created by samara on 9.03.2025.
//

import UIKit
import NimbleViewControllers

// MARK: - Class
class LRSettingsAboutViewController: LRBaseStructuredTableViewController {
	let device = UIDevice.current
	
	override func viewDidLoad() {
		super.viewDidLoad()
		title = .localized("Device Info")
		_setupVersionHeader()
	}

	private func _setupVersionHeader() {
		let header = UIView(frame: CGRect(x: 0, y: 0, width: 320, height: 80))

		let versionLabel = UILabel()
		versionLabel.text = "Lipn0z v2.1"
		versionLabel.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .medium)
		versionLabel.textColor = LipnozTheme.accentPurple.withAlphaComponent(0.7)
		versionLabel.textAlignment = .center
		versionLabel.frame = CGRect(x: 0, y: 20, width: header.bounds.width, height: 20)
		versionLabel.autoresizingMask = [.flexibleWidth]
		header.addSubview(versionLabel)

		let buildLabel = UILabel()
		buildLabel.text = "Educational Jailbreak Tool"
		buildLabel.font = UIFont.systemFont(ofSize: 11, weight: .regular)
		buildLabel.textColor = LipnozTheme.accentPurple.withAlphaComponent(0.4)
		buildLabel.textAlignment = .center
		buildLabel.frame = CGRect(x: 0, y: 42, width: header.bounds.width, height: 16)
		buildLabel.autoresizingMask = [.flexibleWidth]
		header.addSubview(buildLabel)

		header.backgroundColor = .clear
		tableView.tableHeaderView = header
	}

	override func setupSections() {
		sections = [
			(
				title: "Lipn0z",
				items: [
					SectionItem(
						title: .localized("Type"),
						subtitle: device.palera1n.palerain_option_rootless ? "Rootless" : "Rootful"
					),
					SectionItem(
						title: .localized("Flags"),
						subtitle: device.palera1n.flags,
						navigationDestination: LRSettingsFlagsViewController()
					),
					SectionItem(
						title: .localized("Bootstrapped"),
						subtitle: "\(LREnvironment.shared.isBootstrapped.stringValue)"
					)
				]
			),
			(
				title: device.marketingModel,
				items: [
					SectionItem(
						title: .localized("Version"),
						subtitle: device.systemVersion
					),
					SectionItem(
						title: .localized("Model"),
						subtitle: device.marketingModel
					),
					SectionItem(
						title: .localized("Architecture"),
						subtitle: device.architecture
					)
				]
			),
			(
				title: .localized("System"),
				items: [
					SectionItem(
						title: "CF",
						subtitle: device.cfVersion.standard
					),
					SectionItem(
						title: "Kernel",
						subtitle: device.kernelVersion
					)
				]
			),
			(
				title: "",
				items: [
					SectionItem(
						title: "boot-manifest-hash",
						subtitle: device.bootmanifestHash ?? ""
					),
					SectionItem(
						title: "boot-args",
						subtitle: device.bootArgs
					)
				]
			)
		]
	}
}

