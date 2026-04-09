import SwiftUI

// MARK: - Card Variant

public enum MNCardVariant {
    case elevated
    case outlined
    case filled
}

// MARK: - MNCard

public struct MNCard<Content: View>: View {
    let variant: MNCardVariant
    let padding: EdgeInsets
    let content: Content

    public init(
        variant: MNCardVariant = .elevated,
        padding: EdgeInsets = EdgeInsets(
            top: MNSpacing.xl,
            leading: MNSpacing.xl,
            bottom: MNSpacing.xl,
            trailing: MNSpacing.xl
        ),
        @ViewBuilder content: () -> Content
    ) {
        self.variant = variant
        self.padding = padding
        self.content = content()
    }

    public var body: some View {
        content
            .padding(padding)
            .background(backgroundView)
    }

    @ViewBuilder
    private var backgroundView: some View {
        switch variant {
        case .elevated:
            RoundedRectangle(cornerRadius: MNRadius.xl)
                .fill(Color.mnSurfaceFallback)
                .mnShadow(.md)
        case .outlined:
            RoundedRectangle(cornerRadius: MNRadius.xl)
                .fill(Color.mnSurfaceFallback)
                .overlay(
                    RoundedRectangle(cornerRadius: MNRadius.xl)
                        .stroke(Color.mnBorderFallback, lineWidth: MNBorderWidth.normal)
                )
        case .filled:
            RoundedRectangle(cornerRadius: MNRadius.xl)
                .fill(Color.mnBackgroundFallback)
        }
    }
}

// MARK: - MNInfoCard (convenience)

public struct MNInfoCard: View {
    let title: String
    let subtitle: String?
    let value: String?
    let icon: String?
    let variant: MNCardVariant

    public init(
        title: String,
        subtitle: String? = nil,
        value: String? = nil,
        icon: String? = nil,
        variant: MNCardVariant = .elevated
    ) {
        self.title = title
        self.subtitle = subtitle
        self.value = value
        self.icon = icon
        self.variant = variant
    }

    public var body: some View {
        MNCard(variant: variant) {
            HStack(spacing: MNSpacing.lg) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 24))
                        .foregroundColor(Color.mnPrimaryFallback)
                        .frame(width: 44, height: 44)
                        .background(Color.mnPrimaryLightFallback)
                        .clipShape(RoundedRectangle(cornerRadius: MNRadius.md))
                }
                VStack(alignment: .leading, spacing: MNSpacing.xs) {
                    Text(title)
                        .font(MNFont.titleSmall)
                        .foregroundColor(Color.mnTextPrimaryFallback)
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .font(MNFont.bodySmall)
                            .foregroundColor(Color.mnTextSecondaryFallback)
                    }
                }
                Spacer()
                if let value = value {
                    Text(value)
                        .font(MNFont.titleMedium)
                        .foregroundColor(Color.mnPrimaryFallback)
                }
            }
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.lg) {
        MNCard(variant: .elevated) {
            VStack(alignment: .leading, spacing: MNSpacing.sm) {
                Text("Elevated Card")
                    .font(MNFont.titleMedium)
                Text("This card uses a drop shadow to suggest elevation above the surface.")
                    .font(MNFont.bodySmall)
                    .foregroundColor(Color.mnTextSecondaryFallback)
            }
        }
        MNCard(variant: .outlined) {
            Text("Outlined Card")
                .font(MNFont.titleMedium)
        }
        MNCard(variant: .filled) {
            Text("Filled Card")
                .font(MNFont.titleMedium)
        }
        MNInfoCard(
            title: "Heart Rate",
            subtitle: "Last updated 2 min ago",
            value: "72 bpm",
            icon: "heart.fill"
        )
        MNInfoCard(
            title: "Steps Today",
            subtitle: "Goal: 10,000 steps",
            value: "8,432",
            icon: "figure.walk",
            variant: .outlined
        )
    }
    .padding()
}
