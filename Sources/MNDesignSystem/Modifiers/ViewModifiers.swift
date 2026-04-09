import SwiftUI

// MARK: - Scale on Press Modifier

public struct ScaleOnPressModifier: ViewModifier {
    let scale: CGFloat
    @State private var isPressed = false

    public func body(content: Content) -> some View {
        content
            .scaleEffect(isPressed ? scale : 1.0)
            .animation(MNAnimation.spring, value: isPressed)
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in isPressed = true }
                    .onEnded   { _ in isPressed = false }
            )
    }
}

public extension View {
    func scaleOnPress(scale: CGFloat = 0.96) -> some View {
        modifier(ScaleOnPressModifier(scale: scale))
    }
}

// MARK: - Rounded Corner Modifier (specific corners)

public struct RoundedCornerModifier: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    public func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

public extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCornerModifier(radius: radius, corners: corners))
    }
}

// MARK: - Read Size Modifier

public struct SizePreferenceKey: PreferenceKey {
    public static var defaultValue: CGSize = .zero
    public static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        value = nextValue()
    }
}

public extension View {
    func readSize(onChange: @escaping (CGSize) -> Void) -> some View {
        background(
            GeometryReader { geo in
                Color.clear.preference(key: SizePreferenceKey.self, value: geo.size)
            }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}

// MARK: - Haptic Feedback Modifier

public enum MNHapticStyle {
    case light, medium, heavy, success, warning, error
}

public extension View {
    func hapticFeedback(_ style: MNHapticStyle, trigger: some Equatable) -> some View {
        onChange(of: trigger) { _ in
            switch style {
            case .light:
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            case .medium:
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            case .heavy:
                UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
            case .success:
                UINotificationFeedbackGenerator().notificationOccurred(.success)
            case .warning:
                UINotificationFeedbackGenerator().notificationOccurred(.warning)
            case .error:
                UINotificationFeedbackGenerator().notificationOccurred(.error)
            }
        }
    }
}

// MARK: - MNDivider

public struct MNDivider: View {
    let color: Color
    let thickness: CGFloat

    public init(color: Color = Color.mnBorderFallback, thickness: CGFloat = 0.5) {
        self.color = color
        self.thickness = thickness
    }

    public var body: some View {
        Rectangle()
            .fill(color)
            .frame(height: thickness)
    }
}
