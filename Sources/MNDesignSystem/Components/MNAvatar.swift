import SwiftUI

// MARK: - Avatar Size

public enum MNAvatarSize {
    case xs, sm, md, lg, xl

    var dimension: CGFloat {
        switch self {
        case .xs: return 24
        case .sm: return 32
        case .md: return 44
        case .lg: return 64
        case .xl: return 88
        }
    }

    var fontSize: CGFloat {
        switch self {
        case .xs: return 10
        case .sm: return 13
        case .md: return 17
        case .lg: return 24
        case .xl: return 34
        }
    }
}

// MARK: - MNAvatar

public struct MNAvatar: View {
    let name: String
    let imageURL: URL?
    let size: MNAvatarSize
    let showOnlineIndicator: Bool

    public init(
        name: String,
        imageURL: URL? = nil,
        size: MNAvatarSize = .md,
        showOnlineIndicator: Bool = false
    ) {
        self.name = name
        self.imageURL = imageURL
        self.size = size
        self.showOnlineIndicator = showOnlineIndicator
    }

    public var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Group {
                if let url = imageURL {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().scaledToFill()
                        default:
                            initialsView
                        }
                    }
                } else {
                    initialsView
                }
            }
            .frame(width: size.dimension, height: size.dimension)
            .clipShape(Circle())

            if showOnlineIndicator {
                Circle()
                    .fill(Color.mnSuccessFallback)
                    .frame(width: size.dimension * 0.28, height: size.dimension * 0.28)
                    .overlay(Circle().stroke(Color.mnSurfaceFallback, lineWidth: 2))
            }
        }
        .accessibilityLabel(name)
    }

    private var initialsView: some View {
        ZStack {
            Circle()
                .fill(avatarColor)
            Text(initials)
                .font(.system(size: size.fontSize, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
        }
    }

    private var initials: String {
        let parts = name.split(separator: " ")
        let first = parts.first?.prefix(1) ?? ""
        let last  = parts.count > 1 ? parts.last?.prefix(1) ?? "" : ""
        return (first + last).uppercased()
    }

    private var avatarColor: Color {
        let colors: [Color] = [
            Color.mnPrimaryFallback,
            Color.mnInfoFallback,
            Color.mnSuccessFallback,
            Color(hex: "#7B2FBE"),
            Color(hex: "#C05621")
        ]
        let index = abs(name.hashValue) % colors.count
        return colors[index]
    }
}

// MARK: - MNAvatarGroup

public struct MNAvatarGroup: View {
    let names: [String]
    let size: MNAvatarSize
    let maxVisible: Int

    public init(_ names: [String], size: MNAvatarSize = .sm, maxVisible: Int = 4) {
        self.names = names
        self.size = size
        self.maxVisible = maxVisible
    }

    public var body: some View {
        HStack(spacing: -(size.dimension * 0.3)) {
            ForEach(Array(names.prefix(maxVisible).enumerated()), id: \.offset) { index, name in
                MNAvatar(name: name, size: size)
                    .overlay(Circle().stroke(Color.mnSurfaceFallback, lineWidth: 2))
                    .zIndex(Double(maxVisible - index))
            }
            if names.count > maxVisible {
                let overflow = names.count - maxVisible
                ZStack {
                    Circle()
                        .fill(Color.mnBorderFallback)
                        .frame(width: size.dimension, height: size.dimension)
                    Text("+\(overflow)")
                        .font(.system(size: size.fontSize, weight: .semibold))
                        .foregroundColor(Color.mnTextSecondaryFallback)
                }
                .overlay(Circle().stroke(Color.mnSurfaceFallback, lineWidth: 2))
            }
        }
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.xl) {
        HStack(spacing: MNSpacing.lg) {
            MNAvatar(name: "Mahesh Naik", size: .xs)
            MNAvatar(name: "Mahesh Naik", size: .sm)
            MNAvatar(name: "Mahesh Naik", size: .md)
            MNAvatar(name: "Mahesh Naik", size: .lg)
            MNAvatar(name: "Mahesh Naik", size: .xl)
        }
        MNAvatar(name: "Sarah Johnson", size: .lg, showOnlineIndicator: true)
        MNAvatarGroup(["Mahesh Naik", "Sara Kim", "John Doe", "Amy Chen", "Rob Lee", "Priya Patel"])
    }
    .padding()
}
