//
//  LRBootstrapViewController.swift
//  Loader
//
//  Created by samara on 9.03.2025.
//

import UIKit
import NimbleJSON
import NimbleViewControllers

// MARK: - Class
class LRBootstrapViewController: LRBaseTableViewController {
	typealias LRConfigHandler = Result<LRConfig, Error>

	private let _activityIndicator = UIActivityIndicatorView(style: .medium)
	private var _data: LRConfig? = nil
	private let _dataService = FetchService()
	private let _dataURL = URL(string: LREnvironment.config_url())!
	private var _refreshButton: UIBarButtonItem!
	private var _gradientLayer: CAGradientLayer?
	private var _headerView: UIView?

	override func viewDidLoad() {
		super.viewDidLoad()
		_setupHeader()
		_notifyUserIfCertainFlags()
		_load()
		_setupNavigation()
	}

	override func viewDidLayoutSubviews() {
		super.viewDidLayoutSubviews()
		_gradientLayer?.frame = view.bounds
	}

	private func _setupHeader() {
		let header = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: 180))

		let iconSize: CGFloat = 60
		let iconView = UIImageView(frame: CGRect(x: 0, y: 24, width: iconSize, height: iconSize))
		iconView.contentMode = .scaleAspectFit
		iconView.image = UIImage(named: "AppIcon")
		iconView.layer.cornerRadius = 14
		iconView.layer.cornerCurve = .continuous
		iconView.clipsToBounds = true
		iconView.center.x = header.center.x
		LipnozTheme.applyGlowEffect(to: iconView, radius: 16, opacity: 0.6)
		header.addSubview(iconView)

		let titleLabel = UILabel()
		titleLabel.text = "Lipn0z"
		titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
		titleLabel.textColor = LipnozTheme.accentPurple
		titleLabel.textAlignment = .center
		titleLabel.frame = CGRect(x: 0, y: iconView.frame.maxY + 12, width: header.bounds.width, height: 34)
		header.addSubview(titleLabel)

		let subtitleLabel = UILabel()
		subtitleLabel.text = "Jailbreak Loader"
		subtitleLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
		subtitleLabel.textColor = LipnozTheme.accentPurple.withAlphaComponent(0.6)
		subtitleLabel.textAlignment = .center
		subtitleLabel.frame = CGRect(x: 0, y: titleLabel.frame.maxY + 4, width: header.bounds.width, height: 20)
		header.addSubview(subtitleLabel)

		let separator = UIView(frame: CGRect(x: 40, y: header.bounds.height - 1, width: header.bounds.width - 80, height: 1))
		separator.backgroundColor = LipnozTheme.accentPurple.withAlphaComponent(0.2)
		header.addSubview(separator)

		header.backgroundColor = .clear
		tableView.tableHeaderView = header
		_headerView = header
	}

	private func _setupNavigation() {
		_refreshButton = UIBarButtonItem(
			barButtonSystemItem: .refresh,
			target: self,
			action: #selector(self._load)
		)

		_activityIndicator.hidesWhenStopped = true
		_activityIndicator.color = LipnozTheme.accentPurple
		navigationItem.rightBarButtonItem = _refreshButton
	}
	
	private func _beginRefreshing() {
		_activityIndicator.startAnimating()
		navigationItem.rightBarButtonItem = UIBarButtonItem(customView: _activityIndicator)
	}

	private func _endRefreshing() {
		_activityIndicator.stopAnimating()
		navigationItem.rightBarButtonItem = _refreshButton
	}
	
	@objc private func _load() {
		_beginRefreshing()
		
		_dataService.fetch<LRConfig>(from: _dataURL) { [weak self] (result: LRConfigHandler) in
			guard let self = self else { return }

			DispatchQueue.main.async {
				self._endRefreshing()
				
				switch result {
				case .success(let data):
					self._data = data
					self.tableView.reloadDataWithTransition(with: .transitionCrossDissolve, duration: 0.4)
					
					if data.content() == nil {
						UIAlertController.showAlert(
							self, 
							title: "", 
							message: .localized(
								"Bootstrap, managers, and configuration is not available for current jailbreak type", 
								arguments: UIDevice.current.palera1n.palerain_option_rootless ? "rootless" : "rootful"
							), 
							actions: [UIAlertAction(title: "OK", style: .cancel)]
						)
					}
				case .failure(let error):
					self._showError(error.localizedDescription)
				}
			}
		}
	}
	
	private func _notifyUserIfCertainFlags() {
		var alertConfig: (title: String, message: String, buttonTitle: String, action: (() -> Void)?)?
		
		switch true {
		case UIDevice.current.palera1n.palerain_option_force_revert:
			alertConfig = (
				title: .localized("You've removed the jailbreak!"),
				message: .localized("Is Force Reverted", arguments: UIDevice.current.marketingModel),
				buttonTitle: .localized("Reboot"),
				action: {
					self.blackOutController {
						LREnvironment.shared.reboot()
					}
				}
			)
		case UIDevice.current.palera1n.palerain_option_failure || UIDevice.current.palera1n.palerain_option_safemode:
			alertConfig = (
				title: "",
				message: .localized("You've entered safemode by either manually or Lipn0z saved you from it."),
				buttonTitle: .localized("Exit"),
				action: {
					self.blackOutController {
						LREnvironment.jbd.exitFailureSafeMode()
					}
				}
			)
		case LREnvironment.shared.isBootstrapped == .partial_bootstrapped_rootless:
			alertConfig = (
				title: "",
				message: .localized("Detected partial rootless installation. Please re-jailbreak and try again."),
				buttonTitle: .localized("Reboot"),
				action: {
					self.blackOutController {
						LREnvironment.shared.reboot()
					}
				}
			)
		default:
			return
		}
		
		if let config = alertConfig {
			let action = UIAlertAction(title: config.buttonTitle, style: .default) { _ in
				config.action?()
			}
			
			UIAlertController.showAlertWithCancel(
				self,
				title: config.title,
				message: config.message,
				actions: [action]
			)
		}
	}
	
	private func _showError(_ message: String) {
		let retry = UIAlertAction(title: .localized("Retry"), style: .default) { [weak self] _ in
			self?._load()
		}
		
		UIAlertController.showAlertWithCancel(
			self,
			message: message,
			actions: [retry]
		)
	}
}

// MARK: - Class extension: tableview
extension LRBootstrapViewController {
	override func numberOfSections(in tableView: UITableView) -> Int {
		1
	}
	
	override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
		_data?.content()?.managers.count ?? 0
	}
	
	override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
		let cell = tableView.dequeueReusableCell(withIdentifier: "Cell")!
		let manager = _data?.content()?.managers[indexPath.row]

		cell.accessoryType = .disclosureIndicator
		cell.backgroundColor = LipnozTheme.cardBg
		cell.layer.cornerRadius = 12
		cell.layer.cornerCurve = .continuous
		cell.layer.borderWidth = 0.5
		cell.layer.borderColor = LipnozTheme.accentPurple.withAlphaComponent(0.2).cgColor

		let selectedBg = UIView()
		selectedBg.backgroundColor = LipnozTheme.subtlePurple
		cell.selectedBackgroundView = selectedBg

		var content = cell.defaultContentConfiguration()
		content.text = manager?.name
		content.textProperties.color = .white
		content.textProperties.font = .systemFont(ofSize: 16, weight: .semibold)
		content = content.applyingSectionImage(UIImage(named: "unknown")!)
		cell.contentConfiguration = content

		manager?.loadIconImage { image in
			DispatchQueue.main.async {
				var updatedContent = cell.defaultContentConfiguration()
				updatedContent.text = manager?.name
				updatedContent.textProperties.color = .white
				updatedContent.textProperties.font = .systemFont(ofSize: 16, weight: .semibold)
				updatedContent = updatedContent.applyingSectionImage(image)
				cell.contentConfiguration = updatedContent
			}
		}

		return cell
	}
	
	override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
		let manager = _data?.content()?.managers[indexPath.row]
		guard let data = _data, let manager = manager else { return }

		_showManagerPopup(
			with: data,
			using: manager,
			popoverUIView: tableView.cellForRow(at: indexPath)!
		)
		
		tableView.deselectRow(at: indexPath, animated: true)
	}
	
	override func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
		_data?.footer_notice ?? nil
	}
}

// MARK: - Class extension: actions
extension LRBootstrapViewController {
	private func _showManagerPopup(
		with config: LRConfig,
		using manager: LRManager,
		popoverUIView: UIView? = nil
	) {
		let managerInstalled = FileManager.default.fileExists(atPath: manager.filePath.relativePath)
		
		let alertTitle: String? = managerInstalled
		? .localized("%@ is already installed.", arguments: manager.name)
		: nil
		
		let installActionTitle: String = managerInstalled
		? .localized("Reinstall %@", arguments: manager.name)
		: .localized("Install %@", arguments: manager.name)
		
		var actions: [UIAlertAction] = []
		
		if managerInstalled {
			actions.append(UIAlertAction(title: .localized("Open %@", arguments: manager.name), style: .default) { _ in
				UIApplication.shared.openApplication(using: manager.filePath.relativePath)
			})
		}
		
		actions.append(UIAlertAction(title: installActionTitle, style: .default) { _ in
			self._showStagedViewController(with: config, using: manager)
		})
		
		UIAlertController.showAlertWithCancel(
			self,
			popoverUIView,
			title: alertTitle,
			message: nil,
			style: .actionSheet,
			actions: actions
		)
	}
	
	private func _showStagedViewController(with config: LRConfig, using manager: LRManager) {
		let controller = LRStagedViewController(
			title: "Installing",
			config: config,
			manager: manager,
			shouldBootstrap: LREnvironment.shared.isBootstrapped == .not_bootstrapped
		)
		
		let nav = UINavigationController(rootViewController: controller)
		nav.modalPresentationStyle = .custom
		nav.transitioningDelegate = self
		present(nav, animated: true)
	}
}
