import SwiftUI

// MARK: - MNTextField

public struct MNTextField: View {
    let title: String
    let placeholder: String
    let helperText: String?
    let errorText: String?
    let leadingIcon: String?
    let trailingIcon: String?
    let isSecure: Bool
    let keyboardType: UIKeyboardType

    @Binding var text: String
    @State private var isFocused = false
    @State private var isSecureVisible = false
    @FocusState private var fieldFocused: Bool

    public init(
        _ title: String,
        placeholder: String = "",
        text: Binding<String>,
        helperText: String? = nil,
        errorText: String? = nil,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        isSecure: Bool = false,
        keyboardType: UIKeyboardType = .default
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.helperText = helperText
        self.errorText = errorText
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.isSecure = isSecure
        self.keyboardType = keyboardType
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: MNSpacing.xs) {

            // Label
            if !title.isEmpty {
                Text(title)
                    .font(MNFont.labelMedium)
                    .foregroundColor(Color.mnTextSecondaryFallback)
            }

            // Input row
            HStack(spacing: MNSpacing.sm) {
                if let icon = leadingIcon {
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(Color.mnTextSecondaryFallback)
                }

                Group {
                    if isSecure && !isSecureVisible {
                        SecureField(placeholder, text: $text)
                    } else {
                        TextField(placeholder, text: $text)
                    }
                }
                .font(MNFont.bodyMedium)
                .keyboardType(keyboardType)
                .autocorrectionDisabled()
                .focused($fieldFocused)
                .onChange(of: fieldFocused) { isFocused = $0 }

                if isSecure {
                    Button(action: { isSecureVisible.toggle() }) {
                        Image(systemName: isSecureVisible ? "eye.slash" : "eye")
                            .font(.system(size: 16))
                            .foregroundColor(Color.mnTextSecondaryFallback)
                    }
                } else if let icon = trailingIcon {
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(Color.mnTextSecondaryFallback)
                }
            }
            .padding(.horizontal, MNSpacing.lg)
            .frame(height: 48)
            .background(
                RoundedRectangle(cornerRadius: MNRadius.md)
                    .fill(Color.mnSurfaceFallback)
            )
            .overlay(
                RoundedRectangle(cornerRadius: MNRadius.md)
                    .stroke(borderColor, lineWidth: hasError ? MNBorderWidth.thick : MNBorderWidth.normal)
            )
            .animation(MNAnimation.fast, value: isFocused)
            .animation(MNAnimation.fast, value: hasError)

            // Helper / Error
            if let error = errorText {
                Label(error, systemImage: "exclamationmark.circle.fill")
                    .font(MNFont.labelSmall)
                    .foregroundColor(Color.mnErrorFallback)
                    .transition(.move(edge: .top).combined(with: .opacity))
            } else if let helper = helperText {
                Text(helper)
                    .font(MNFont.labelSmall)
                    .foregroundColor(Color.mnTextSecondaryFallback)
            }
        }
        .animation(MNAnimation.normal, value: errorText)
    }

    private var hasError: Bool { errorText != nil }

    private var borderColor: Color {
        if hasError   { return Color.mnErrorFallback }
        if isFocused  { return Color.mnPrimaryFallback }
        return Color.mnBorderFallback
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: MNSpacing.xl) {
        MNTextField("Email", placeholder: "you@example.com",
                    text: .constant(""),
                    leadingIcon: "envelope")
        MNTextField("Password", placeholder: "Enter password",
                    text: .constant("secret"),
                    isSecure: true)
        MNTextField("Username", placeholder: "mahesh_naik",
                    text: .constant("mahesh"),
                    helperText: "This will be your public handle.")
        MNTextField("Email", placeholder: "you@example.com",
                    text: .constant("bad@"),
                    errorText: "Please enter a valid email address.")
    }
    .padding()
}
