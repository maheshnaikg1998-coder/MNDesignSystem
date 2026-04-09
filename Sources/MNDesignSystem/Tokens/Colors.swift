import SwiftUI

// MARK: - Color Tokens

public extension Color {

    // MARK: Brand
    static let mnPrimary        = Color("mnPrimary",        bundle: .module)
    static let mnPrimaryLight   = Color("mnPrimaryLight",   bundle: .module)
    static let mnPrimaryDark    = Color("mnPrimaryDark",    bundle: .module)

    // MARK: Semantic
    static let mnSuccess        = Color("mnSuccess",        bundle: .module)
    static let mnWarning        = Color("mnWarning",        bundle: .module)
    static let mnError          = Color("mnError",          bundle: .module)
    static let mnInfo           = Color("mnInfo",           bundle: .module)

    // MARK: Neutral
    static let mnBackground     = Color("mnBackground",     bundle: .module)
    static let mnSurface        = Color("mnSurface",        bundle: .module)
    static let mnBorder         = Color("mnBorder",         bundle: .module)
    static let mnTextPrimary    = Color("mnTextPrimary",    bundle: .module)
    static let mnTextSecondary  = Color("mnTextSecondary",  bundle: .module)
    static let mnTextDisabled   = Color("mnTextDisabled",   bundle: .module)
}

// MARK: - Hardcoded fallbacks (no asset catalog required in SPM previews)

public extension Color {
    static let mnPrimaryFallback        = Color(hex: "#2D5A27")
    static let mnPrimaryLightFallback   = Color(hex: "#EEF4EC")
    static let mnErrorFallback          = Color(hex: "#D32F2F")
    static let mnWarningFallback        = Color(hex: "#F57C00")
    static let mnSuccessFallback        = Color(hex: "#388E3C")
    static let mnInfoFallback           = Color(hex: "#1976D2")
    static let mnTextPrimaryFallback    = Color(hex: "#111111")
    static let mnTextSecondaryFallback  = Color(hex: "#666666")
    static let mnSurfaceFallback        = Color(hex: "#FFFFFF")
    static let mnBorderFallback         = Color(hex: "#E8E5DF")
    static let mnBackgroundFallback     = Color(hex: "#F8F6F1")
}
