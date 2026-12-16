//
//  ARCTabBarPlacementTests.swift
//  ARCUIComponents
//
//  Created by ARC Labs Studio on 11/12/2026.
//

import SwiftUI
import Testing
@testable import ARCUIComponents

/// Checks that each ``ARCTabBarPlacement`` reaches SwiftUI as the matching placement.
@Suite("ARCTabBarPlacement Tests")
struct ARCTabBarPlacementTests {
    @available(iOS 18.0, macOS 15.0, *)
    @Test("automatic maps to the automatic adaptable placement") func automatic_mapsToAutomatic() {
        #expect(ARCTabBarPlacement.automatic.adaptablePlacement == AdaptableTabBarPlacement.automatic)
    }

    @available(iOS 18.0, macOS 15.0, *)
    @Test("tabBar maps to the tab bar adaptable placement") func tabBar_mapsToTabBar() {
        #expect(ARCTabBarPlacement.tabBar.adaptablePlacement == AdaptableTabBarPlacement.tabBar)
    }

    #if os(macOS)
    @available(iOS 18.0, macOS 15.0, *)
    @Test("sidebar falls back to automatic on macOS") func sidebar_fallsBackOnMacOS() {
        #expect(ARCTabBarPlacement.sidebar.adaptablePlacement == AdaptableTabBarPlacement.automatic)
    }
    #else
    @available(iOS 18.0, macOS 15.0, *)
    @Test("sidebar maps to the sidebar adaptable placement") func sidebar_mapsToSidebar() {
        #expect(ARCTabBarPlacement.sidebar.adaptablePlacement == AdaptableTabBarPlacement.sidebar)
    }
    #endif
}
