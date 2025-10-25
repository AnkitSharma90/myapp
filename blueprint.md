# Project Blueprint

## Overview

This document outlines the structure, features, and design of the "Bharat" social media application.

## Implemented Features

*   **Theming:**
    *   Light and Dark mode support with a theme toggle.
    *   Custom color scheme based on the Indian flag (Saffron, White, Green, and Navy Blue).
    *   Custom typography using Google Fonts (Oswald, Roboto, Open Sans).
    *   Themed components: AppBar, ElevatedButton, BottomNavigationBar.
*   **Navigation:**
    *   Bottom navigation bar with three main screens: Feed, Reels, and Profile.
    *   Basic navigation to a Chat screen.
*   **Screens:**
    *   **Feed Screen:** Displays a scrollable list of posts with a custom search bar.
    *   **Reels Screen:** Displays a vertically swipeable feed of short videos.
    *   **Profile Screen:** A nested scroll view with a flexible app bar, profile header, and tabbed view for posts.
    *   **Chat Screen:** A simple list of chats.
*   **Widgets:**
    *   `PostCard`: Displays a single post with user avatar, image, caption, and like/comment counts.
    *   `ReelCard`: Displays a single reel with video playback and user information.
    *   `ProfileHeader`: The header section of the profile screen.
    *   `SearchBar`: A custom search bar widget.

## Current Task: Fix Compilation Errors

The following steps were taken to resolve the compilation errors:

1.  **`lib/screens/profile_screen.dart`**: The `_ProfileScreenState` class was made public (`ProfileScreenState`) to resolve the "Invalid use of a private type in a public API" error.
2.  **`lib/screens/chat_screen.dart`**: The `_ChatScreenState` class was made public (`ChatScreenState`).
3.  **`lib/widgets/reel_card.dart`**:
    *   The `_ReelCardState` class was made public (`ReelCardState`).
    *   The deprecated `VideoPlayerController.network` was replaced with `VideoPlayerController.networkUrl`.
4.  **`lib/main.dart`**:
    *   All private state classes (`_HomePageState`, `_FeedScreenState`, `_ReelsScreenState`) were made public.
    *   The deprecated `background` property in `ColorScheme` was replaced with `surface`.
    *   Resolved the ambiguous import of `SearchBar` by adding a prefix to the custom `SearchBar` import: `import 'package:myapp/widgets/search_bar.dart' as custom;`.
    *   Corrected the import of `material.dart` to resolve a cascade of errors related to Material Design components.
5.  **`test/widget_test.dart`**: Removed an unnecessary `const` keyword when instantiating the `MyApp` widget.