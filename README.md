## Lab Activity 1: discussion

### Overview
In `NewsFeedCard`, the media section is rendered dynamically using the `hasImage` flag alongside an optional `imageUrl`. This lets `NewsFeedScreen` control whether a post includes media without creating separate card components for text-only and image posts[cite: 10, 11].

### Dynamic Rendering Logic (`_buildPostMedia()`)
* **When `hasImage` is `false`:** Returns minimal vertical spacing (`SizedBox`) so posts without images do not display an empty media box or excess blank space[cite: 10].
* **When `hasImage` is `true` and `imageUrl` is provided:** Renders an `Image.network` widget using `BoxFit.cover`, with an `errorBuilder` fallback to `Placeholder()` if loading fails.
* **When `hasImage` is `true` and `imageUrl` is empty or null:** Renders a sized `Placeholder()` widget so the layout keeps a consistent frame[cite: 10].

### Takeaway
Separating media rendering into `_buildPostMedia()` keeps `NewsFeedCard.build()` readable and makes each feed item adapt smoothly to its data[cite: 10].