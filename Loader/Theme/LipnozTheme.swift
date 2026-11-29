import UIKit

enum LipnozTheme {
    static let primaryPurple = UIColor(red: 0.55, green: 0.12, blue: 0.85, alpha: 1.0)
    static let deepPurple = UIColor(red: 0.30, green: 0.05, blue: 0.55, alpha: 1.0)
    static let accentPurple = UIColor(red: 0.70, green: 0.30, blue: 1.0, alpha: 1.0)
    static let darkBg = UIColor(red: 0.06, green: 0.04, blue: 0.12, alpha: 1.0)
    static let cardBg = UIColor(red: 0.10, green: 0.07, blue: 0.18, alpha: 1.0)
    static let subtlePurple = UIColor(red: 0.14, green: 0.10, blue: 0.24, alpha: 1.0)
    static let glowPurple = UIColor(red: 0.60, green: 0.20, blue: 1.0, alpha: 0.3)

    static func makeGradientLayer(frame: CGRect, topColor: UIColor? = nil, bottomColor: UIColor? = nil) -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.frame = frame
        gradient.colors = [
            (topColor ?? deepPurple).cgColor,
            (bottomColor ?? darkBg).cgColor
        ]
        gradient.locations = [0.0, 0.6]
        gradient.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradient.endPoint = CGPoint(x: 0.5, y: 1.0)
        return gradient
    }

    static func applyGlowEffect(to view: UIView, color: UIColor? = nil, radius: CGFloat = 12, opacity: Float = 0.5) {
        view.layer.shadowColor = (color ?? accentPurple).cgColor
        view.layer.shadowRadius = radius
        view.layer.shadowOpacity = opacity
        view.layer.shadowOffset = .zero
    }

    static func makeGlowingBorderView(frame: CGRect, cornerRadius: CGFloat = 16) -> UIView {
        let container = UIView(frame: frame)
        container.backgroundColor = cardBg
        container.layer.cornerRadius = cornerRadius
        container.layer.cornerCurve = .continuous
        container.layer.borderWidth = 1
        container.layer.borderColor = accentPurple.withAlphaComponent(0.3).cgColor
        applyGlowEffect(to: container, radius: 8, opacity: 0.3)
        return container
    }
}
