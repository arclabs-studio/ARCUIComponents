//
//  ARCTabViewDemoScreen.swift
//  ARCUIComponentsDemo
//
//  Created by ARC Labs Studio on 19/01/2026.
//

import ARCUIComponents
import SwiftUI

/// Demo screen showcasing ARCTabView functionality
///
/// Provides an interactive demonstration of the ARCTabView component
/// with configurable options for style and search.
@available(iOS 18.0, *) struct ARCTabViewDemoScreen: View {
    // MARK: - State

    @State private var selectedTab: DemoAppTab = .home
    @State private var showSearchTab = true
    @State private var sidebarAdaptable = false
    @State private var tabBarPlacement: ARCTabBarPlacement?
    @State private var isFullScreenDemo = false

    // MARK: - Body

    var body: some View {
        List {
            configurationSection
            previewSection
            fullScreenDemoSection
        }
        .navigationTitle("ARCTabView")
        .listStyle(.insetGrouped)
        .fullScreenCover(isPresented: $isFullScreenDemo) {
            fullScreenDemoView
        }
    }

    // MARK: - Configuration Section

    private var configurationSection: some View {
        Section {
            // Sidebar Adaptable Toggle
            Toggle("Sidebar Adaptable (iPad)", isOn: $sidebarAdaptable)

            // Default Tab Bar Placement Picker
            Picker("Default Placement", selection: $tabBarPlacement) {
                Text("System Default").tag(ARCTabBarPlacement?.none)
                Text("Automatic").tag(ARCTabBarPlacement?.some(.automatic))
                Text("Tab Bar").tag(ARCTabBarPlacement?.some(.tabBar))
                Text("Sidebar").tag(ARCTabBarPlacement?.some(.sidebar))
            }
            .disabled(!sidebarAdaptable)

            // Search Tab Toggle
            Toggle("Show Search Tab", isOn: $showSearchTab)
        } header: {
            Text("Configuration")
        } footer: {
            Text("""
            Sidebar adaptable uses sidebar style on iPad. On iOS 27, Default Placement can ask for a \
            sidebar on iPhone, such as the inner display of iPhone Duo. Search uses TabRole.search.
            """)
        }
    }

    // MARK: - Preview Section

    private var previewSection: some View {
        Section {
            VStack(spacing: 0) {
                embeddedDemoView
            }
            .frame(height: 350)
            .listRowInsets(EdgeInsets())
        } header: {
            Text("Preview")
        } footer: {
            Text("Tap a tab to see it in action. The badge on Favorites shows notification count.")
        }
    }

    // MARK: - Full Screen Demo Section

    private var fullScreenDemoSection: some View {
        Section {
            Button {
                isFullScreenDemo = true
            } label: {
                HStack {
                    Label("Open Full Screen Demo", systemImage: "arrow.up.left.and.arrow.down.right")
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
            }
        } header: {
            Text("Full Screen")
        } footer: {
            Text("Experience ARCTabView in a full screen environment to better understand the navigation flow.")
        }
    }

    // MARK: - Demo Views

    @ViewBuilder private var embeddedDemoView: some View {
        if showSearchTab {
            ARCTabView(selection: $selectedTab,
                       searchValue: .search,
                       sidebarAdaptable: sidebarAdaptable,
                       defaultTabBarPlacement: tabBarPlacement) { tab in
                TabContentView(tab: tab)
            } search: {
                SearchContentView()
            }
        } else {
            ARCTabView(selection: $selectedTab,
                       sidebarAdaptable: sidebarAdaptable,
                       defaultTabBarPlacement: tabBarPlacement) { tab in
                TabContentView(tab: tab)
            }
        }
    }

    private var fullScreenDemoView: some View {
        NavigationStack {
            if showSearchTab {
                ARCTabView(selection: $selectedTab,
                           searchValue: .search,
                           sidebarAdaptable: sidebarAdaptable,
                           defaultTabBarPlacement: tabBarPlacement) { tab in
                    FullScreenTabContent(tab: tab)
                } search: {
                    FullScreenSearchContent()
                }
            } else {
                ARCTabView(selection: $selectedTab,
                           sidebarAdaptable: sidebarAdaptable,
                           defaultTabBarPlacement: tabBarPlacement) { tab in
                    FullScreenTabContent(tab: tab)
                }
            }
        }
        .overlay(alignment: .topTrailing) {
            Button {
                isFullScreenDemo = false
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
                    .symbolRenderingMode(.hierarchical)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

// MARK: - Demo Tab Enum

@available(iOS 18.0, *) private enum DemoAppTab: String, ARCTabItem {
    case home
    case favorites
    case profile
    case search

    nonisolated static var allCases: [DemoAppTab] {
        [.home, .favorites, .profile]
    }

    var id: String {
        rawValue
    }

    var title: LocalizedStringKey {
        switch self {
        case .home: "Home"
        case .favorites: "Favorites"
        case .profile: "Profile"
        case .search: "Search"
        }
    }

    var icon: String {
        switch self {
        case .home: "house.fill"
        case .favorites: "heart.fill"
        case .profile: "person.fill"
        case .search: "magnifyingglass"
        }
    }

    var badge: Int? {
        switch self {
        case .favorites: 5
        default: nil
        }
    }
}

// MARK: - Content Views

@available(iOS 18.0, *) private struct TabContentView: View {
    let tab: DemoAppTab

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: tab.icon)
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text(tab.title)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}

@available(iOS 18.0, *) private struct SearchContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text("Search")
                .font(.headline)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}

@available(iOS 18.0, *) private struct FullScreenTabContent: View {
    let tab: DemoAppTab

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 12) {
                    Image(systemName: tab.icon)
                        .font(.system(size: 60))
                        .foregroundStyle(.blue.gradient)

                    Text(tab.title)
                        .font(.largeTitle.bold())
                }
                .padding(.top, 40)

                // Sample content
                ForEach(Array(1 ... 5), id: \.self) { index in
                    HStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.blue.opacity(0.1))
                            .frame(width: 60, height: 60)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Item \(index)")
                                .font(.headline)

                            Text("Sample content for \(tab.rawValue)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(tab.title)
    }
}

@available(iOS 18.0, *) private struct FullScreenSearchContent: View {
    @State private var searchText = ""

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)

            Text("Search")
                .font(.largeTitle.bold())

            Text("Type to search...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Search")
        .searchable(text: $searchText)
    }
}

// MARK: - Previews

#Preview("Demo Screen") {
    if #available(iOS 18.0, *) {
        NavigationStack {
            ARCTabViewDemoScreen()
        }
    }
}
