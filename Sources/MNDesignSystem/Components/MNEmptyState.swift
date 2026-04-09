import SwiftUI

// MARK: - MNEmptyState

public struct MNEmptyState: View {
    let icon: String
    let title: String
    let message: String
    let actionTitle: String?
    let action: (() -> Void)?

    public init(
        icon: String = "tray",
        title: String,
        message: String,
        actionTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.icon = icon
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.action = action
    }

    public var body: some View {
        VStack(spacing: MNSpacing.xl) {
            Spacer()

            Image(systemName: icon)
                .font(.system(size: 56, weight: .thin))
                .foregroundColor(Color.mnTextSecondaryFallback.opacity(0.5))
                .symbolRenderingMode(.hierarchical)

            VStack(spacing: MNSpacing.sm) {
                Text(title)
                    .font(MNFont.titleMedium)
                    .foregroundColor(Color.mnTextPrimaryFallback)
                    .multilineTextAlignment(.center)

                Text(message)
                    .font(MNFont.bodyMedium)
                    .foregroundColor(Color.mnTextSecondaryFallback)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, MNSpacing.xxl)
            }

            if let actionTitle = actionTitle, let action = action {
                MNButton(actionTitle, variant: .primary, action: action)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Preview

#Preview {
    MNEmptyState(
        icon: "heart.slash",
        title: "No saved workouts",
        message: "Complete a workout to see your history here.",
        actionTitle: "Start a workout"
    ) {
        print("Start tapped")
    }
}
