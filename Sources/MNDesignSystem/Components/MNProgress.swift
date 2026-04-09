import SwiftUI

// MARK: - MNProgressBar

public struct MNProgressBar: View {
    let value: Double
    let total: Double
    let label: String?
    let showPercentage: Bool
    let height: CGFloat
    let color: Color

    public init(
        value: Double,
        total: Double = 100,
        label: String? = nil,
        showPercentage: Bool = false,
        height: CGFloat = 8,
        color: Color = Color.mnPrimaryFallback
    ) {
        self.value = value
        self.total = total
        self.label = label
        self.showPercentage = showPercentage
        self.height = height
        self.color = color
    }

    private var progress: Double {
        guard total > 0 else { return 0 }
        return min(max(value / total, 0), 1)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: MNSpacing.xs) {
            if label != nil || showPercentage {
                HStack {
                    if let label = label {
                        Text(label)
                            .font(MNFont.labelMedium)
                            .foregroundColor(Color.mnTextSecondaryFallback)
                    }
                    Spacer()
                    if showPercentage {
                        Text("\(Int(progress * 100))%")
                            .font(MNFont.labelMedium)
                            .foregroundColor(Color.mnTextSecondaryFallback)
                    }
                }
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: MNRadius.full)
                        .fill(Color.mnBorderFallback)
                        .frame(height: height)

                    RoundedRectangle(cornerRadius: MNRadius.full)
                        .fill(color)
                        .frame(width: geo.size.width * progress, height: height)
                        .animation(MNAnimation.slow, value: progress)
                }
            }
            .frame(height: height)
        }
        .accessibilityValue("\(Int(progress * 100)) percent")
    }
}

// MARK: - MNSkeleton (Loading Placeholder)

public struct MNSkeleton: View {
    let width: CGFloat?
    let height: CGFloat
    let cornerRadius: CGFloat

    @State private var isAnimating = false

    public init(
        width: CGFloat? = nil,
        height: CGFloat = 16,
        cornerRadius: CGFloat = MNRadius.sm
    ) {
        self.width = width
        self.height = height
        self.cornerRadius = cornerRadius
    }

    public var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(
                LinearGradient(
                    colors: [
                        Color.mnBorderFallback,
                        Color.mnBorderFallback.opacity(0.5),
                        Color.mnBorderFallback
                    ],
                    startPoint: isAnimating ? .leading : .trailing,
                    endPoint: isAnimating ? .trailing : .leading
                )
            )
            .frame(width: width, height: height)
            .onAppear {
                withAnimation(
                    Animation.linear(duration: 1.4).repeatForever(autoreverses: false)
                ) {
                    isAnimating = true
                }
            }
    }
}

// MARK: - MNSkeletonCard (convenience)

public struct MNSkeletonCard: View {
    public init() {}

    public var body: some View {
        MNCard(variant: .outlined) {
            VStack(alignment: .leading, spacing: MNSpacing.md) {
                HStack(spacing: MNSpacing.md) {
                    MNSkeleton(width: 44, height: 44, cornerRadius: MNRadius.full)
                    VStack(alignment: .leading, spacing: MNSpacing.xs) {
                        MNSkeleton(width: 140, height: 14)
                        MNSkeleton(width: 100, height: 12)
                    }
                }
                MNSkeleton(height: 12)
                MNSkeleton(height: 12)
                MNSkeleton(width: 180, height: 12)
            }
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.xl) {
        MNProgressBar(value: 65, label: "Profile completion", showPercentage: true)
        MNProgressBar(value: 8432, total: 10000, label: "Steps today",
                      showPercentage: true, height: 12,
                      color: Color.mnSuccessFallback)
        MNProgressBar(value: 3, total: 5, label: "Onboarding",
                      showPercentage: true, height: 6,
                      color: Color.mnInfoFallback)
        Divider()
        MNSkeletonCard()
        HStack(spacing: MNSpacing.sm) {
            MNSkeleton(width: 44, height: 44, cornerRadius: MNRadius.full)
            VStack(alignment: .leading, spacing: 6) {
                MNSkeleton(width: 120, height: 14)
                MNSkeleton(width: 80,  height: 12)
            }
        }
    }
    .padding()
}
