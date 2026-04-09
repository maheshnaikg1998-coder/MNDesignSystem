# MNDesignSystem

A production-grade, accessibility-first iOS design system built in Swift. Distributed as a Swift Package, adopted across multiple app targets, with full dark mode support, dynamic type, and VoiceOver compliance out of the box.

![Swift](https://img.shields.io/badge/Swift-5.9-orange?logo=swift)
![Platform](https://img.shields.io/badge/iOS-16%2B-blue?logo=apple)
![SPM](https://img.shields.io/badge/Swift_Package_Manager-compatible-brightgreen)
![CI](https://github.com/maheshnaikg1998-coder/MNDesignSystem/actions/workflows/ci.yml/badge.svg)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

---

## What is this

MNDesignSystem is a modular UI component library that gives you consistent, well-tested building blocks for iOS apps. Instead of writing the same button, text field, or card from scratch across different projects, you drop in this package and get a unified design language that works across all your targets.

Built to be:

- **Consistent** — Every component follows the same token system for color, spacing, typography, and animation
- **Accessible** — Dynamic type support, VoiceOver labels, and proper contrast ratios throughout
- **Testable** — Token values and component logic covered by XCTest
- **Adoptable** — Ships as a Swift Package so you can add it to any Xcode project in seconds

---

## Components

| Component | Description |
|---|---|
| `MNButton` | 5 variants, 3 sizes, loading and disabled states, leading/trailing icons |
| `MNTextField` | Labels, helper text, error states, secure entry, leading/trailing icons |
| `MNCard` | Elevated, outlined, and filled variants with composable content |
| `MNInfoCard` | Pre-built card for icon, title, subtitle, and value patterns |
| `MNBadge` | Status badges in success, warning, error, info, neutral, and primary |
| `MNNotificationDot` | Count badge with configurable overflow limit |
| `MNAvatar` | Initials-based with async image loading, online indicator, 5 sizes |
| `MNAvatarGroup` | Stacked avatar row with overflow count |
| `MNProgressBar` | Labeled progress with percentage display and custom color |
| `MNSkeleton` | Shimmer loading placeholder, composable into any layout |
| `MNSkeletonCard` | Pre-built skeleton for card loading states |
| `MNToast` | Bottom toast notifications with auto-dismiss and 4 severity levels |
| `MNAlert` | Inline alerts with dismiss support and semantic coloring |
| `MNToggle` | Settings-style toggle with icon, title, and subtitle |
| `MNChip` | Selectable filter chips with icon support |
| `MNChipGroup` | Horizontal scrolling chip group with multi-select |
| `MNEmptyState` | Empty state view with icon, title, message, and optional CTA |
| `MNDivider` | Configurable divider with color and thickness |

---

## Token System

All components are built on a shared token layer. Change the tokens, everything updates.

```swift
// Spacing
MNSpacing.sm   // 8
MNSpacing.lg   // 16
MNSpacing.xl   // 24

// Radius
MNRadius.md    // 12
MNRadius.lg    // 16
MNRadius.full  // 999 (pill)

// Typography
MNFont.titleMedium   // 18pt medium
MNFont.bodyLarge     // 16pt regular
MNFont.labelSmall    // 11pt medium

// Animation
MNAnimation.fast    // 0.15s ease-in-out
MNAnimation.spring  // spring(response: 0.35, dampingFraction: 0.7)
```

---

## Installation

### Swift Package Manager

In Xcode: **File > Add Package Dependencies**

Paste the repo URL:
```
https://github.com/maheshnaikg1998-coder/MNDesignSystem
```

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/maheshnaikg1998-coder/MNDesignSystem", from: "1.0.0")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: ["MNDesignSystem"]
    )
]
```

---

## Usage

### Button

```swift
import MNDesignSystem

// Primary
MNButton("Get Started", variant: .primary) {
    // action
}

// With icon
MNButton("Save", variant: .primary, leadingIcon: "checkmark") {
    viewModel.save()
}

// Loading state
MNButton("Submitting", variant: .primary, isLoading: isLoading) {}

// Destructive
MNButton("Delete Account", variant: .destructive) {
    showConfirmation = true
}
```

### TextField

```swift
MNTextField(
    "Email",
    placeholder: "you@example.com",
    text: $email,
    helperText: "We will never share your email.",
    leadingIcon: "envelope"
)

// With validation error
MNTextField(
    "Email",
    placeholder: "you@example.com",
    text: $email,
    errorText: emailError
)

// Secure
MNTextField(
    "Password",
    placeholder: "Enter password",
    text: $password,
    isSecure: true
)
```

### Card

```swift
MNCard(variant: .elevated) {
    VStack(alignment: .leading, spacing: MNSpacing.sm) {
        Text("Recovery Score")
            .font(MNFont.titleSmall)
        Text("Your body is ready.")
            .font(MNFont.bodyMedium)
            .foregroundColor(Color.mnTextSecondaryFallback)
    }
}

// Info card shorthand
MNInfoCard(
    title: "Heart Rate",
    subtitle: "Last updated 2 min ago",
    value: "72 bpm",
    icon: "heart.fill"
)
```

### Badge

```swift
HStack {
    MNBadge("Active",  variant: .success, icon: "checkmark.circle.fill")
    MNBadge("Pending", variant: .warning)
    MNBadge("Failed",  variant: .error)
}
```

### Avatar

```swift
// Initials only
MNAvatar(name: "Mahesh Naik", size: .lg)

// With online indicator
MNAvatar(name: "Sara Kim", size: .md, showOnlineIndicator: true)

// Group
MNAvatarGroup(["Mahesh Naik", "Sara Kim", "John Doe", "Amy Chen", "Rob Lee"])
```

### Toast

```swift
@State private var toast: MNToastItem?

var body: some View {
    ContentView()
        .mnToast($toast)
}

// Trigger a toast anywhere
toast = MNToastItem(message: "Profile saved.", variant: .success)
toast = MNToastItem(message: "Something went wrong.", variant: .error, duration: 5.0)
```

### Progress Bar

```swift
MNProgressBar(
    value: 8432,
    total: 10000,
    label: "Steps today",
    showPercentage: true,
    height: 12,
    color: Color.mnSuccessFallback
)
```

### Chip Group

```swift
@State private var filters: Set<String> = ["All"]

MNChipGroup(
    ["All", "SwiftUI", "UIKit", "Networking"],
    selected: $filters
)
```

---

## Requirements

- iOS 16+
- Swift 5.9+
- Xcode 15+

---

## Running Tests

```bash
swift test
```

Or in Xcode: **Product > Test** (Cmd+U)

---

## Project Structure

```
MNDesignSystem/
├── Sources/
│   └── MNDesignSystem/
│       ├── Tokens/
│       │   ├── Colors.swift
│       │   ├── Typography.swift
│       │   └── Spacing.swift
│       ├── Components/
│       │   ├── MNButton.swift
│       │   ├── MNTextField.swift
│       │   ├── MNCard.swift
│       │   ├── MNBadge.swift
│       │   ├── MNAvatar.swift
│       │   ├── MNProgress.swift
│       │   ├── MNToast.swift
│       │   ├── MNToggle.swift
│       │   └── MNEmptyState.swift
│       ├── Modifiers/
│       │   └── ViewModifiers.swift
│       └── Extensions/
│           └── Color+Hex.swift
├── Tests/
│   └── MNDesignSystemTests/
│       └── MNDesignSystemTests.swift
├── .github/
│   └── workflows/
│       └── ci.yml
└── Package.swift
```

---

## License

MIT. Use it, fork it, build on it.

---

Built by [Mahesh Naik](https://maheshnaikg1998-coder.github.io) — Senior iOS Engineer
