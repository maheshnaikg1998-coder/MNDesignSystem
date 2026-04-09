import SwiftUI

// MARK: - Spacing Tokens

public enum MNSpacing {
    public static let xxs: CGFloat = 2
    public static let xs:  CGFloat = 4
    public static let sm:  CGFloat = 8
    public static let md:  CGFloat = 12
    public static let lg:  CGFloat = 16
    public static let xl:  CGFloat = 24
    public static let xxl: CGFloat = 32
    public static let xxxl: CGFloat = 48
    public static let section: CGFloat = 64
}

// MARK: - Corner Radius Tokens

public enum MNRadius {
    public static let none:   CGFloat = 0
    public static let xs:     CGFloat = 4
    public static let sm:     CGFloat = 8
    public static let md:     CGFloat = 12
    public static let lg:     CGFloat = 16
    public static let xl:     CGFloat = 20
    public static let xxl:    CGFloat = 28
    public static let full:   CGFloat = 999
}

// MARK: - Shadow Tokens

public struct MNShadow {
    public let color: Color
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat

    public static let none = MNShadow(color: .clear, radius: 0, x: 0, y: 0)

    public static let sm = MNShadow(
        color: Color.black.opacity(0.06),
        radius: 4, x: 0, y: 2
    )
    public static let md = MNShadow(
        color: Color.black.opacity(0.08),
        radius: 10, x: 0, y: 4
    )
    public static let lg = MNShadow(
        color: Color.black.opacity(0.12),
        radius: 24, x: 0, y: 8
    )
}

public extension View {
    func mnShadow(_ shadow: MNShadow) -> some View {
        self.shadow(
            color: shadow.color,
            radius: shadow.radius,
            x: shadow.x,
            y: shadow.y
        )
    }
}

// MARK: - Border Tokens

public enum MNBorderWidth {
    public static let thin:   CGFloat = 0.5
    public static let normal: CGFloat = 1
    public static let thick:  CGFloat = 2
}

// MARK: - Animation Tokens

public enum MNAnimation {
    public static let fast    = Animation.easeInOut(duration: 0.15)
    public static let normal  = Animation.easeInOut(duration: 0.25)
    public static let slow    = Animation.easeInOut(duration: 0.4)
    public static let spring  = Animation.spring(response: 0.35, dampingFraction: 0.7)
    public static let bouncy  = Animation.spring(response: 0.4,  dampingFraction: 0.6)
}
