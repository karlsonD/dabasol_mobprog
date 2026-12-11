## Lab Activity 1: discussion

### Overview
In `NewsFeedCard`, the media section is rendered dynamically using the `hasImage` flag alongside an optional `imageUrl`. This lets `NewsFeedScreen` control whether a post includes media without creating separate card components for text-only and image posts[cite: 10, 11].

### Dynamic Rendering Logic (`_buildPostMedia()`)
* **When `hasImage` is `false`:** Returns minimal vertical spacing (`SizedBox`) so posts without images do not display an empty media box or excess blank space[cite: 10].
* **When `hasImage` is `true` and `imageUrl` is provided:** Renders an `Image.network` widget using `BoxFit.cover`, with an `errorBuilder` fallback to `Placeholder()` if loading fails.
* **When `hasImage` is `true` and `imageUrl` is empty or null:** Renders a sized `Placeholder()` widget so the layout keeps a consistent frame[cite: 10].

### Takeaway
Separating media rendering into `_buildPostMedia()` keeps `NewsFeedCard.build()` readable and makes each feed item adapt smoothly to its data[cite: 10].

## Lab Activity 2: Discussion

### Managing Posts and Notifications Efficiently
To handle 10 newsfeed posts and 20 notifications without manually repeating widgets or causing layout overflow, I organized the data into structured lists (`PostData` objects for posts and structured entries for notifications) and rendered them dynamically using `ListView.builder` and `ListView.separated` in `newsfeed_screen.dart` and `notification_screen.dart`. Using list builders lazy-loads visible items for smooth scrolling, separates notification entries cleanly with `Divider`, and applies responsive sizing via `flutter_screenutil`.

### Accomplishing the Enhancements
* **10 Posts & 20 Notifications:** Populated 10 NBA-themed posts in `newsfeed_screen.dart` and 20 notifications in `notification_screen.dart`, pairing `notification.dart` with `notification_screen.dart` using an alias (`as notif`) to avoid naming conflicts with Flutter's built-in `Notification` class.
* **Enhancement 1 (Dynamic Posts):** Added likes, comments, and shares counts, a date per post, and a `hasPlaceholder` flag in `PostData` so each card renders distinct engagement stats, dates, and optional media blocks inside `newsfeed_card.dart`.
* **Enhancement 2 (Dynamic AppBar Title):** Bound the `AppBar` title in `home_screen.dart` to the active `_selectedIndex` so the header updates automatically when switching tabs.
* **Enhancement 3 (More BottomNavigationBarItems):** Expanded the bottom navigation bar in `home_screen.dart` with additional tabs (`Home`, `Notifications`, `Profile`, and `Menu`) using `BottomNavigationBarType.fixed` and matching screen/title lists.
* **Enhancement 4 (Custom App Name):** Renamed the application to **LEBRONBOOK** via `APP_NAME` in `constants.dart` (used in `main.dart` and `home_screen.dart`) and updated the Android `android:label` in `AndroidManifest.xml`.
* **Enhancement 5 (Custom Color Palette):** Defined custom theme color constants in `constants.dart` and reused them across `main.dart`, `home_screen.dart`, `newsfeed_card.dart`, and `notification.dart` for visual consistency.

### Challenges Encountered and Solutions
* **Generic Type Syntax Error in `notification_screen.dart`:** A missing/malformed generic list declaration (`List>`) caused a cascade of Dart analyzer errors on line 13. Fixing the list declaration and saving the file resolved the errors.
* **Emulator Logcat Noise vs. Running App:** While running `flutter run`, verbose Android emulator logs (such as Bluetooth hardware error messages) made the terminal look stuck even after the app had compiled and launched on the emulator. Checking the emulator window and `flutter run` key commands confirmed the build succeeded.
* **External Image Loading on Emulator:** Network image URLs fell back to the error placeholder when emulator network/DNS access was slow or unavailable, which can be resolved by using local assets in `assets/images/` with `Image.asset` and `pubspec.yaml` asset declarations.

## Lab Activity 3: Discussion

### Integrating Reusable Widgets Across Screens
In Lab Activity 3A, I integrated reusable widgets (`PostCard`, `CustomInfo`, and `CustomButton`) across `newsfeed_screen.dart`, `notification_screen.dart`, and `profile_screen.dart` so layout logic is shared instead of duplicated. `PostCard` renders feed items on both the newsfeed and the profile's **Posts** tab, `CustomInfo` displays structured entries in both notifications and the **About** tab, and `CustomButton` provides consistent elevated, outlined, and text action buttons using `flutter_screenutil`. I also added a `buildSmartImage` helper that handles network URLs, local asset paths, and empty or failed image fallbacks.

### Challenges Encountered and Solutions
* **Renaming Existing Widget Files & Updating Imports:** Renaming `newsfeed_card.dart` to `post_card.dart` and `notification.dart` to `custom_info.dart` broke old imports and class references, which I resolved by updating all screen imports and widget calls.
* **Nested Scrollables (`GridView.count` & Tabs inside `SingleChildScrollView`):** Placing a `GridView.count` and tabbed content inside a vertical scroll view required `shrinkWrap: true`, `NeverScrollableScrollPhysics()`, and tab-index switching so scrolling stays smooth without layout height conflicts.