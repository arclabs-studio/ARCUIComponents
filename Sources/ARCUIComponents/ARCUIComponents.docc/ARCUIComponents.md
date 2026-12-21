# ``ARCUIComponents``

Premium UI components for iOS following Apple's Human Interface Guidelines.

## Overview

ARCUIComponents is a modern Swift package providing beautifully designed, reusable UI components that feel native to Apple's ecosystem. Built with **Clean Architecture**, **Swift 6**, and the latest **SwiftUI** features.

Each component is crafted to match Apple's design language as seen in their flagship apps like Music, Podcasts, Fitness, and App Store.

## Topics

### Getting Started

- <doc:GettingStarted>
- <doc:NamingConventions>
- <doc:ARCDesignSystem>

### Components

- <doc:ARCMenu>
- <doc:ARCAIRecommender>
- <doc:ARCFavoriteButton>
- <doc:ARCListCard>
- <doc:ARCRatingView>
- <doc:ARCEmptyState>
- <doc:ARCCarousel>
- <doc:ARCSegmentedControl>
- <doc:ARCProgress>
- <doc:ARCTextField>
- <doc:ThematicArtwork>

### ARCMenu

- ``ARCMenu``
- ``ARCMenuButton``
- ``ARCMenuViewModel``
- ``ARCMenuUser``
- ``ARCMenuItem``
- ``ARCMenuConfiguration``
- ``ARCMenuIconStyle``
- ``ARCMenuUserImage``
- ``ARCMenuIcon``
- ``ARCMenuHapticStyle``

### ARCAIRecommender

- ``ARCAIRecommender``
- ``ARCAIRecommenderConfiguration``
- ``AIRecommenderMode``
- ``AIRecommenderCategory``
- ``AIRecommenderItem``
- ``AIRecommenderImageSource``
- ``AIRecommenderQuestion``
- ``AIRecommenderAnswers``

### ARCFavoriteButton

- ``ARCFavoriteButton``

### ARCListCard

- ``ARCListCard``
- ``ARCListCardConfiguration``

### ARCRatingView

- ``ARCRatingView``
- ``ARCRatingStyle``
- ``ARCRatingViewConfiguration``

### ARCEmptyState

- ``ARCEmptyState``
- ``ARCEmptyStateConfiguration``

### ARCCarousel

- ``ARCCarousel``
- ``ARCFeaturedCarousel``
- ``ARCCarouselConfiguration``

### ARCSegmentedControl

- ``ARCSegmentedControl``
- ``ARCSegment``
- ``ARCSegmentedControlConfiguration``

### ARCProgress

- ``ARCLinearProgress``
- ``ARCLinearProgressConfiguration``
- ``ARCCircularProgress``
- ``ARCCircularProgressConfiguration``
- ``ARCStepIndicator``
- ``ARCStepIndicatorConfiguration``

### ARCTextField

- ``ARCTextField``
- ``ARCSecureField``
- ``ARCTextFieldConfiguration``
- ``ARCTextFieldValidation``

### ARCTabView

- ``ARCTabView``
- ``ARCTabItem``
- ``ARCTabBarPlacement``

### ThematicArtwork

- ``ARCThemedArtworkView``
- ``ARCThemedLoaderView``
- ``ArtworkTypeProtocol``
- ``ArtworkTheme``
- ``ArtworkConfiguration``
- ``ArtworkAnimationType``
- ``ShimmerModifier``
- ``HeartShape``

### Core Models

- ``ARCBackgroundStyle``
- ``ARCShadow``
- ``LiquidGlassConfigurable``

### Effects

- ``LiquidGlassModifier``

### Views

- ``ARCMenuUserHeader``
- ``ARCMenuItemRow``

### Showcases

- ``ARCMenuShowcase``
- ``ARCAIRecommenderShowcase``
- ``ARCListCardShowcase``
- ``ARCRatingViewShowcase``
- ``ARCEmptyStateShowcase``
- ``ARCCarouselShowcase``
- ``ARCSegmentedControlShowcase``
- ``ARCProgressShowcase``
- ``ARCTextFieldShowcase``
- ``LiquidGlassShowcase``

## Installation

Add ARCUIComponents to your project using Swift Package Manager:

```swift
dependencies: [
    .package(url: "https://github.com/arclabs-studio/ARCUIComponents.git", from: "1.0.0")
]
```

## Quick Start

```swift
import ARCUIComponents

struct ContentView: View {
    @State private var showMenu = false
    @State private var menuViewModel = ARCMenuViewModel(
        user: ARCMenuUser(
            name: "Your Name",
            email: "you@email.com",
            avatarImage: .initials("YN")
        ),
        menuItems: [
            .Common.profile { /* handle profile */ },
            .Common.settings { /* handle settings */ },
            .Common.logout { /* handle logout */ }
        ]
    )

    var body: some View {
        NavigationStack {
            YourContentView()
                .arcMenuToolbarButton(isPresented: $showMenu, viewModel: menuViewModel)
        }
        .arcMenu(isPresented: $showMenu, viewModel: menuViewModel)
    }
}
```

## Requirements

- iOS 17.0+
- iPadOS 17.0+
- Swift 6.0+
- Xcode 16.0+

> **Platform Focus**: ARCUIComponents is designed for iOS and iPadOS,
> following mobile-first design patterns and Apple's Human Interface Guidelines
> for touch-based interfaces.

## Design Philosophy

### Apple First
Every component follows Apple's Human Interface Guidelines meticulously. We study Apple's native apps and replicate their design patterns.

### Performance
Optimized for smooth 60-120Hz animations. Minimal view updates, efficient rendering, and proper use of SwiftUI's view lifecycle.

### Accessibility
Full VoiceOver support, Dynamic Type, high contrast modes, and reduced motion preferences.

### Type Safety
Leverages Swift's type system for compile-time safety. No stringly-typed APIs or runtime crashes.

## Architecture

Built with Clean Architecture principles:

```
Sources/ARCUIComponents/
├── ARCMenu/           # Menu component (MVVM)
├── ARCAIRecommender/  # AI recommendation component
├── ARCFavorites/      # Favorite button component
├── ARCLists/          # List card component
├── ARCEmptyState/     # Empty state component
├── ARCEffects/        # Visual effects (Liquid Glass)
├── Navigation/        # Tab view and navigation components
├── ThematicArtwork/   # Themed placeholders and loaders
├── Core/              # Shared models and protocols
└── ARCUIComponents.docc/  # Documentation
```
