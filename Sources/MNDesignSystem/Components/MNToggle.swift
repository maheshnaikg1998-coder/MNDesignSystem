import SwiftUI

// MARK: - MNToggle

public struct MNToggle: View {
    let title: String
    let subtitle: String?
    let icon: String?
    @Binding var isOn: Bool

    public init(
        _ title: String,
        subtitle: String? = nil,
        icon: String? = nil,
        isOn: Binding<Bool>
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self._isOn = isOn
    }

    public var body: some View {
        HStack(spacing: MNSpacing.md) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(Color.mnPrimaryFallback)
                    .frame(width: 36, height: 36)
                    .background(Color.mnPrimaryLightFallback)
                    .clipShape(RoundedRectangle(cornerRadius: MNRadius.sm))
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(MNFont.bodyMedium)
                    .foregroundColor(Color.mnTextPrimaryFallback)
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(MNFont.bodySmall)
                        .foregroundColor(Color.mnTextSecondaryFallback)
                }
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(Color.mnPrimaryFallback)
        }
        .padding(.vertical, MNSpacing.sm)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - MNChip (Selectable Filter Chip)

public struct MNChip: View {
    let title: String
    let icon: String?
    @Binding var isSelected: Bool

    public init(
        _ title: String,
        icon: String? = nil,
        isSelected: Binding<Bool>
    ) {
        self.title = title
        self.icon = icon
        self._isSelected = isSelected
    }

    public var body: some View {
        Button(action: { isSelected.toggle() }) {
            HStack(spacing: MNSpacing.xs) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 12, weight: .medium))
                }
                Text(title)
                    .font(MNFont.labelMedium)
                    .lineLimit(1)
            }
            .foregroundColor(isSelected ? Color.mnPrimaryFallback : Color.mnTextSecondaryFallback)
            .padding(.horizontal, MNSpacing.md)
            .padding(.vertical, MNSpacing.sm)
            .background(
                Capsule()
                    .fill(isSelected ? Color.mnPrimaryLightFallback : Color.mnSurfaceFallback)
                    .overlay(
                        Capsule()
                            .stroke(
                                isSelected ? Color.mnPrimaryFallback.opacity(0.4) : Color.mnBorderFallback,
                                lineWidth: MNBorderWidth.normal
                            )
                    )
            )
            .animation(MNAnimation.fast, value: isSelected)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - MNChipGroup

public struct MNChipGroup: View {
    let options: [String]
    @Binding var selected: Set<String>

    public init(_ options: [String], selected: Binding<Set<String>>) {
        self.options = options
        self._selected = selected
    }

    public var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: MNSpacing.sm) {
                ForEach(options, id: \.self) { option in
                    MNChip(
                        option,
                        isSelected: Binding(
                            get: { selected.contains(option) },
                            set: { isOn in
                                if isOn { selected.insert(option) }
                                else    { selected.remove(option) }
                            }
                        )
                    )
                }
            }
            .padding(.horizontal, MNSpacing.xs)
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(alignment: .leading, spacing: MNSpacing.xl) {
        VStack(spacing: 0) {
            MNToggle("Notifications", subtitle: "Receive push alerts", icon: "bell.fill", isOn: .constant(true))
            Divider()
            MNToggle("Dark Mode", icon: "moon.fill", isOn: .constant(false))
            Divider()
            MNToggle("Analytics", subtitle: "Help improve the app", icon: "chart.bar.fill", isOn: .constant(true))
        }
        .padding(.horizontal, MNSpacing.lg)

        MNChipGroup(
            ["All", "SwiftUI", "UIKit", "Combine", "Core Data", "Networking"],
            selected: .constant(["All", "SwiftUI"])
        )
    }
    .padding()
}
