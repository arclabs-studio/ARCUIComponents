//
//  ARCTabBarPlacement.swift
//  ARCUIComponents
//
//  Created by ARC Labs Studio on 11/12/2026.
//

import SwiftUI

/// Where an ``ARCTabView`` shows its tabs by default when the system lets it choose.
///
/// Takes effect only with `sidebarAdaptable: true`, and only on iOS 27 or later.
/// On earlier versions the tab view keeps its default placement.
///
/// On iPhone, `.sidebarAdaptable` alone shows a bottom tab bar on every width.
/// ``sidebar`` asks for a sidebar instead, for example on the inner display of a
/// foldable iPhone. The system makes the final choice.
///
/// The placement has no effect on iPadOS, where the tab bar adapts on its own.
public enum ARCTabBarPlacement: Sendable {
    /// Lets the system pick the placement.
    case automatic

    /// Prefers the tab bar.
    case tabBar

    /// Prefers the sidebar where the window supports one.
    ///
    /// macOS has no adaptable sidebar placement, so it falls back to ``automatic`` there.
    case sidebar
}

// MARK: - SwiftUI Mapping

@available(iOS 18.0, macOS 15.0, *) extension ARCTabBarPlacement {
    /// The SwiftUI placement passed to `defaultTabBarPlacement(_:)`.
    var adaptablePlacement: AdaptableTabBarPlacement {
        switch self {
        case .automatic:
            return .automatic
        case .tabBar:
            return .tabBar
        case .sidebar:
            #if os(macOS)
            return .automatic
            #else
            return .sidebar
            #endif
        }
    }
}
