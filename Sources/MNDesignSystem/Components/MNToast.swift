import SwiftUI

// MARK: - Toast Model

public struct MNToastItem: Equatable {
    public let id: UUID
    public let message: String
    public let variant: MNBadgeVariant
    public let duration: TimeInterval

    public init(
        message: String,
        variant: MNBadgeVariant = .info,
        duration: TimeInterval = 3.0
    ) {
        self.id = UUID()
        self.message = message
        self.variant = variant
        self.duration = duration
    }

    public static func == (lhs: MNToastItem, rhs: MNToastItem) -> Bool {
        lhs.id == rhs.id
    }
}

// MARK: - MNToast View

public struct MNToast: View {
    let item: MNToastItem

    public init(_ item: MNToastItem) {
        self.item = item
    }

    public var body: some View {
        HStack(spacing: MNSpacing.md) {
            Image(systemName: iconName)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(foregroundColor)

            Text(item.message)
                .font(MNFont.bodyMedium)
                .foregroundColor(Color.mnTextPrimaryFallback)
                .lineLimit(2)

            Spacer()
        }
        .padding(.horizontal, MNSpacing.lg)
        .padding(.vertical, MNSpacing.md)
        .background(
            RoundedRectangle(cornerRadius: MNRadius.lg)
                .fill(Color.mnSurfaceFallback)
                .mnShadow(.lg)
                .overlay(
                    RoundedRectangle(cornerRadius: MNRadius.lg)
                        .stroke(Color.mnBorderFallback, lineWidth: MNBorderWidth.thin)
                )
        )
        .padding(.horizontal, MNSpacing.xl)
    }

    private var iconName: String {
        switch item.variant {
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error:   return "xmark.circle.fill"
        case .info:    return "info.circle.fill"
        default:       return "info.circle.fill"
        }
    }

    private var foregroundColor: Color {
        switch item.variant {
        case .success: return Color.mnSuccessFallback
        case .warning: return Color.mnWarningFallback
        case .error:   return Color.mnErrorFallback
        default:       return Color.mnInfoFallback
        }
    }
}

// MARK: - Toast Modifier

public struct MNToastModifier: ViewModifier {
    @Binding var toast: MNToastItem?

    public func body(content: Content) -> some View {
        ZStack(alignment: .bottom) {
            content
            if let item = toast {
                MNToast(item)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + item.duration) {
                            withAnimation(MNAnimation.normal) { toast = nil }
                        }
                    }
                    .padding(.bottom, MNSpacing.xl)
                    .zIndex(999)
            }
        }
        .animation(MNAnimation.spring, value: toast)
    }
}

public extension View {
    func mnToast(_ toast: Binding<MNToastItem?>) -> some View {
        modifier(MNToastModifier(toast: toast))
    }
}

// MARK: - MNAlert

public struct MNAlert: View {
    let title: String
    let message: String
    let variant: MNBadgeVariant
    let isDismissable: Bool
    @Binding var isVisible: Bool

    public init(
        title: String,
        message: String,
        variant: MNBadgeVariant = .info,
        isDismissable: Bool = true,
        isVisible: Binding<Bool>
    ) {
        self.title = title
        self.message = message
        self.variant = variant
        self.isDismissable = isDismissable
        self._isVisible = isVisible
    }

    public var body: some View {
        if isVisible {
            HStack(alignment: .top, spacing: MNSpacing.md) {
                Image(systemName: iconName)
                    .font(.system(size: 18))
                    .foregroundColor(accentColor)
                    .padding(.top, 2)

                VStack(alignment: .leading, spacing: MNSpacing.xs) {
                    Text(title)
                        .font(MNFont.labelLarge)
                        .foregroundColor(Color.mnTextPrimaryFallback)
                    Text(message)
                        .font(MNFont.bodySmall)
                        .foregroundColor(Color.mnTextSecondaryFallback)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                if isDismissable {
                    Button(action: {
                        withAnimation(MNAnimation.normal) { isVisible = false }
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(Color.mnTextSecondaryFallback)
                    }
                }
            }
            .padding(MNSpacing.lg)
            .background(
                RoundedRectangle(cornerRadius: MNRadius.lg)
                    .fill(accentColor.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: MNRadius.lg)
                            .stroke(accentColor.opacity(0.25), lineWidth: MNBorderWidth.normal)
                    )
            )
            .transition(.opacity.combined(with: .scale(scale: 0.97)))
        }
    }

    private var iconName: String {
        switch variant {
        case .success: return "checkmark.circle.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .error:   return "xmark.octagon.fill"
        default:       return "info.circle.fill"
        }
    }

    private var accentColor: Color {
        switch variant {
        case .success: return Color.mnSuccessFallback
        case .warning: return Color.mnWarningFallback
        case .error:   return Color.mnErrorFallback
        default:       return Color.mnInfoFallback
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.lg) {
        MNAlert(
            title: "Success",
            message: "Your profile has been updated.",
            variant: .success,
            isVisible: .constant(true)
        )
        MNAlert(
            title: "Warning",
            message: "Your session expires in 5 minutes.",
            variant: .warning,
            isVisible: .constant(true)
        )
        MNAlert(
            title: "Error",
            message: "Could not connect to the server. Please try again.",
            variant: .error,
            isVisible: .constant(true)
        )
        MNAlert(
            title: "Info",
            message: "A new app version is available.",
            variant: .info,
            isVisible: .constant(true)
        )
    }
    .padding()
}
