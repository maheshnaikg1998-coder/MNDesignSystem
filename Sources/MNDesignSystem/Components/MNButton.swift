import SwiftUI

// MARK: - Button Style Variants

public enum MNButtonVariant {
    case primary
    case secondary
    case outline
    case ghost
    case destructive
}

// MARK: - Button Size

public enum MNButtonSize {
    case small
    case medium
    case large

    var height: CGFloat {
        switch self {
        case .small:  return 36
        case .medium: return 48
        case .large:  return 56
        }
    }

    var font: Font {
        switch self {
        case .small:  return MNFont.labelLarge
        case .medium: return MNFont.labelLarge
        case .large:  return MNFont.titleSmall
        }
    }

    var horizontalPadding: CGFloat {
        switch self {
        case .small:  return MNSpacing.md
        case .medium: return MNSpacing.xl
        case .large:  return MNSpacing.xxl
        }
    }
}

// MARK: - MNButton

public struct MNButton: View {
    let title: String
    let variant: MNButtonVariant
    let size: MNButtonSize
    let isLoading: Bool
    let isDisabled: Bool
    let leadingIcon: String?
    let trailingIcon: String?
    let action: () -> Void

    @State private var isPressed = false

    public init(
        _ title: String,
        variant: MNButtonVariant = .primary,
        size: MNButtonSize = .medium,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.size = size
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.action = action
    }

    public var body: some View {
        Button(action: {
            if !isDisabled && !isLoading { action() }
        }) {
            HStack(spacing: MNSpacing.sm) {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: foregroundColor))
                        .scaleEffect(0.8)
                } else {
                    if let leading = leadingIcon {
                        Image(systemName: leading)
                            .font(size.font)
                    }
                    Text(title)
                        .font(size.font)
                        .lineLimit(1)
                    if let trailing = trailingIcon {
                        Image(systemName: trailing)
                            .font(size.font)
                    }
                }
            }
            .foregroundColor(foregroundColor)
            .frame(height: size.height)
            .padding(.horizontal, size.horizontalPadding)
            .background(backgroundView)
            .scaleEffect(isPressed ? 0.97 : 1.0)
            .opacity(isDisabled ? 0.4 : 1.0)
            .animation(MNAnimation.spring, value: isPressed)
        }
        .buttonStyle(PressButtonStyle(isPressed: $isPressed))
        .disabled(isDisabled || isLoading)
        .accessibilityLabel(title)
        .accessibilityAddTraits(isDisabled ? .isButton : [])
    }

    @ViewBuilder
    private var backgroundView: some View {
        switch variant {
        case .primary:
            RoundedRectangle(cornerRadius: MNRadius.full)
                .fill(Color.mnPrimaryFallback)
        case .secondary:
            RoundedRectangle(cornerRadius: MNRadius.full)
                .fill(Color.mnPrimaryLightFallback)
        case .outline:
            RoundedRectangle(cornerRadius: MNRadius.full)
                .stroke(Color.mnBorderFallback, lineWidth: MNBorderWidth.normal)
        case .ghost:
            RoundedRectangle(cornerRadius: MNRadius.full)
                .fill(Color.clear)
        case .destructive:
            RoundedRectangle(cornerRadius: MNRadius.full)
                .fill(Color.mnErrorFallback)
        }
    }

    private var foregroundColor: Color {
        switch variant {
        case .primary:     return .white
        case .secondary:   return Color.mnPrimaryFallback
        case .outline:     return Color.mnTextPrimaryFallback
        case .ghost:       return Color.mnTextPrimaryFallback
        case .destructive: return .white
        }
    }
}

// MARK: - Press Button Style

struct PressButtonStyle: ButtonStyle {
    @Binding var isPressed: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .onChange(of: configuration.isPressed) { newValue in
                isPressed = newValue
            }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.lg) {
        MNButton("Get Started", variant: .primary) {}
        MNButton("Learn More", variant: .secondary) {}
        MNButton("Cancel", variant: .outline) {}
        MNButton("Skip", variant: .ghost) {}
        MNButton("Delete Account", variant: .destructive) {}
        MNButton("Loading...", variant: .primary, isLoading: true) {}
        MNButton("Disabled", variant: .primary, isDisabled: true) {}
        MNButton("With Icon", variant: .primary, leadingIcon: "star.fill") {}
        MNButton("Small", variant: .primary, size: .small) {}
        MNButton("Large", variant: .primary, size: .large) {}
    }
    .padding()
}
