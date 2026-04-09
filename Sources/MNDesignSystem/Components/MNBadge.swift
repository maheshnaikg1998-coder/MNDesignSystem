import SwiftUI

// MARK: - Badge Variant

public enum MNBadgeVariant {
    case success
    case warning
    case error
    case info
    case neutral
    case primary
}

// MARK: - MNBadge

public struct MNBadge: View {
    let text: String
    let variant: MNBadgeVariant
    let icon: String?

    public init(_ text: String, variant: MNBadgeVariant = .neutral, icon: String? = nil) {
        self.text = text
        self.variant = variant
        self.icon = icon
    }

    public var body: some View {
        HStack(spacing: MNSpacing.xs) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 10, weight: .medium))
            }
            Text(text)
                .font(MNFont.labelSmall)
                .lineLimit(1)
        }
        .foregroundColor(foregroundColor)
        .padding(.horizontal, MNSpacing.sm)
        .padding(.vertical, MNSpacing.xs)
        .background(
            Capsule()
                .fill(backgroundColor)
        )
        .accessibilityLabel(text)
    }

    private var backgroundColor: Color {
        switch variant {
        case .success: return Color.mnSuccessFallback.opacity(0.12)
        case .warning: return Color.mnWarningFallback.opacity(0.12)
        case .error:   return Color.mnErrorFallback.opacity(0.12)
        case .info:    return Color.mnInfoFallback.opacity(0.12)
        case .neutral: return Color.mnBorderFallback
        case .primary: return Color.mnPrimaryLightFallback
        }
    }

    private var foregroundColor: Color {
        switch variant {
        case .success: return Color.mnSuccessFallback
        case .warning: return Color.mnWarningFallback
        case .error:   return Color.mnErrorFallback
        case .info:    return Color.mnInfoFallback
        case .neutral: return Color.mnTextSecondaryFallback
        case .primary: return Color.mnPrimaryFallback
        }
    }
}

// MARK: - MNNotificationDot (small count badge)

public struct MNNotificationDot: View {
    let count: Int
    let limit: Int

    public init(count: Int, limit: Int = 99) {
        self.count = count
        self.limit = limit
    }

    private var label: String {
        count > limit ? "\(limit)+" : "\(count)"
    }

    public var body: some View {
        Group {
            if count > 0 {
                Text(label)
                    .font(MNFont.labelSmall)
                    .foregroundColor(.white)
                    .padding(.horizontal, count > 9 ? 6 : 4)
                    .frame(minWidth: 18, minHeight: 18)
                    .background(Color.mnErrorFallback)
                    .clipShape(Capsule())
            }
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.lg) {
        HStack(spacing: MNSpacing.sm) {
            MNBadge("Active",   variant: .success, icon: "checkmark.circle.fill")
            MNBadge("Pending",  variant: .warning, icon: "clock.fill")
            MNBadge("Failed",   variant: .error,   icon: "xmark.circle.fill")
            MNBadge("New",      variant: .info)
            MNBadge("Draft",    variant: .neutral)
            MNBadge("Featured", variant: .primary)
        }
        HStack(spacing: MNSpacing.lg) {
            MNNotificationDot(count: 0)
            MNNotificationDot(count: 3)
            MNNotificationDot(count: 12)
            MNNotificationDot(count: 120)
        }
    }
    .padding()
}
