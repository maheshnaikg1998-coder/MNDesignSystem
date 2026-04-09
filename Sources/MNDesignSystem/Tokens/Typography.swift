import SwiftUI

// MARK: - Typography Tokens

public enum MNFont {

    // MARK: Display
    public static let displayLarge  = Font.system(size: 57, weight: .bold,   design: .rounded)
    public static let displayMedium = Font.system(size: 45, weight: .bold,   design: .rounded)
    public static let displaySmall  = Font.system(size: 36, weight: .bold,   design: .rounded)

    // MARK: Headline
    public static let headlineLarge  = Font.system(size: 32, weight: .semibold)
    public static let headlineMedium = Font.system(size: 28, weight: .semibold)
    public static let headlineSmall  = Font.system(size: 24, weight: .semibold)

    // MARK: Title
    public static let titleLarge  = Font.system(size: 22, weight: .medium)
    public static let titleMedium = Font.system(size: 18, weight: .medium)
    public static let titleSmall  = Font.system(size: 14, weight: .medium)

    // MARK: Body
    public static let bodyLarge  = Font.system(size: 16, weight: .regular)
    public static let bodyMedium = Font.system(size: 14, weight: .regular)
    public static let bodySmall  = Font.system(size: 12, weight: .regular)

    // MARK: Label
    public static let labelLarge  = Font.system(size: 14, weight: .medium)
    public static let labelMedium = Font.system(size: 12, weight: .medium)
    public static let labelSmall  = Font.system(size: 11, weight: .medium)
}

// MARK: - Line Height Modifier

public struct LineHeightModifier: ViewModifier {
    let lineHeight: CGFloat
    let fontSize: CGFloat

    public func body(content: Content) -> some View {
        content
            .lineSpacing(lineHeight - fontSize)
            .padding(.vertical, (lineHeight - fontSize) / 2)
    }
}

public extension View {
    func lineHeight(_ height: CGFloat, fontSize: CGFloat) -> some View {
        modifier(LineHeightModifier(lineHeight: height, fontSize: fontSize))
    }
}
