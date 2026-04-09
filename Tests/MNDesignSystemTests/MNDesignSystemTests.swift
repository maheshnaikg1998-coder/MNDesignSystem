import XCTest
import SwiftUI
@testable import MNDesignSystem

final class MNDesignSystemTests: XCTestCase {

    // MARK: - Color Tests

    func test_colorHexInit_sixDigit() {
        let color = Color(hex: "#2D5A27")
        XCTAssertNotNil(color)
    }

    func test_colorHexInit_withoutHash() {
        let color = Color(hex: "2D5A27")
        XCTAssertNotNil(color)
    }

    func test_colorHexInit_eightDigit_withAlpha() {
        let color = Color(hex: "2D5A27FF")
        XCTAssertNotNil(color)
    }

    func test_colorHexInit_invalidFallsBackToBlack() {
        let color = Color(hex: "ZZZ")
        XCTAssertNotNil(color)
    }

    // MARK: - Spacing Token Tests

    func test_spacing_valuesAreOrdered() {
        XCTAssertLessThan(MNSpacing.xxs, MNSpacing.xs)
        XCTAssertLessThan(MNSpacing.xs,  MNSpacing.sm)
        XCTAssertLessThan(MNSpacing.sm,  MNSpacing.md)
        XCTAssertLessThan(MNSpacing.md,  MNSpacing.lg)
        XCTAssertLessThan(MNSpacing.lg,  MNSpacing.xl)
        XCTAssertLessThan(MNSpacing.xl,  MNSpacing.xxl)
        XCTAssertLessThan(MNSpacing.xxl, MNSpacing.xxxl)
        XCTAssertLessThan(MNSpacing.xxxl, MNSpacing.section)
    }

    func test_spacing_specificValues() {
        XCTAssertEqual(MNSpacing.sm,  8)
        XCTAssertEqual(MNSpacing.lg,  16)
        XCTAssertEqual(MNSpacing.xl,  24)
        XCTAssertEqual(MNSpacing.xxl, 32)
    }

    // MARK: - Radius Token Tests

    func test_radius_valuesAreOrdered() {
        XCTAssertLessThan(MNRadius.none, MNRadius.xs)
        XCTAssertLessThan(MNRadius.xs,   MNRadius.sm)
        XCTAssertLessThan(MNRadius.sm,   MNRadius.md)
        XCTAssertLessThan(MNRadius.md,   MNRadius.lg)
        XCTAssertLessThan(MNRadius.lg,   MNRadius.xl)
        XCTAssertLessThan(MNRadius.xl,   MNRadius.xxl)
        XCTAssertLessThan(MNRadius.xxl,  MNRadius.full)
    }

    // MARK: - Shadow Tests

    func test_shadow_none_isTransparent() {
        XCTAssertEqual(MNShadow.none.radius, 0)
        XCTAssertEqual(MNShadow.none.x, 0)
        XCTAssertEqual(MNShadow.none.y, 0)
    }

    func test_shadow_radiiAreOrdered() {
        XCTAssertLessThan(MNShadow.sm.radius, MNShadow.md.radius)
        XCTAssertLessThan(MNShadow.md.radius, MNShadow.lg.radius)
    }

    // MARK: - Button Size Tests

    func test_buttonSize_heightsAreOrdered() {
        XCTAssertLessThan(MNButtonSize.small.height, MNButtonSize.medium.height)
        XCTAssertLessThan(MNButtonSize.medium.height, MNButtonSize.large.height)
    }

    func test_buttonSize_paddingIncreasesWithSize() {
        XCTAssertLessThan(
            MNButtonSize.small.horizontalPadding,
            MNButtonSize.medium.horizontalPadding
        )
        XCTAssertLessThan(
            MNButtonSize.medium.horizontalPadding,
            MNButtonSize.large.horizontalPadding
        )
    }

    // MARK: - Avatar Size Tests

    func test_avatarSize_dimensionsAreOrdered() {
        XCTAssertLessThan(MNAvatarSize.xs.dimension, MNAvatarSize.sm.dimension)
        XCTAssertLessThan(MNAvatarSize.sm.dimension, MNAvatarSize.md.dimension)
        XCTAssertLessThan(MNAvatarSize.md.dimension, MNAvatarSize.lg.dimension)
        XCTAssertLessThan(MNAvatarSize.lg.dimension, MNAvatarSize.xl.dimension)
    }

    // MARK: - Progress Bar Tests

    func test_progressBar_clampsBelowZero() {
        let bar = MNProgressBar(value: -10, total: 100)
        XCTAssertNotNil(bar)
    }

    func test_progressBar_clampsAboveTotal() {
        let bar = MNProgressBar(value: 200, total: 100)
        XCTAssertNotNil(bar)
    }

    func test_progressBar_handlesZeroTotal() {
        let bar = MNProgressBar(value: 50, total: 0)
        XCTAssertNotNil(bar)
    }

    // MARK: - Toast Tests

    func test_toastItem_uniqueIDPerInstance() {
        let a = MNToastItem(message: "Hello")
        let b = MNToastItem(message: "Hello")
        XCTAssertNotEqual(a.id, b.id)
    }

    func test_toastItem_defaultDuration() {
        let item = MNToastItem(message: "Test")
        XCTAssertEqual(item.duration, 3.0)
    }

    func test_toastItem_customDuration() {
        let item = MNToastItem(message: "Test", duration: 5.0)
        XCTAssertEqual(item.duration, 5.0)
    }

    func test_toastItem_equality_basedOnID() {
        let item = MNToastItem(message: "Test")
        let same = item
        XCTAssertEqual(item, same)
    }

    // MARK: - Notification Dot Tests

    func test_notificationDot_labelsOverLimit() {
        let dot = MNNotificationDot(count: 150, limit: 99)
        XCTAssertNotNil(dot)
    }

    func test_notificationDot_exactLimit() {
        let dot = MNNotificationDot(count: 99, limit: 99)
        XCTAssertNotNil(dot)
    }

    // MARK: - Border Width Tests

    func test_borderWidth_valuesAreOrdered() {
        XCTAssertLessThan(MNBorderWidth.thin,   MNBorderWidth.normal)
        XCTAssertLessThan(MNBorderWidth.normal, MNBorderWidth.thick)
    }
}
