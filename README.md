# 📱 Instagram Feed Clone — ZREX Flutter Assignment (v3)

A pixel-perfect replication of the Instagram app built with Flutter + Riverpod.

---

## 🏗️ State Management — Flutter Riverpod

**Why Riverpod?**

| Concern | Riverpod advantage |
|---|---|
| Type safety | Compile-time checked — no runtime errors |
| No BuildContext | `StateNotifier` is pure Dart, fully decoupled from UI |
| Testability | Every provider overridable in tests with zero boilerplate |
| Auto-dispose | Providers clean up when no longer watched |
| Boilerplate | Far less than Bloc — no Event/State classes needed |

**Providers used:**
| Provider | Type | Purpose |
|---|---|---|
| `postRepositoryProvider` | `Provider` | Injects `PostRepository` |
| `storiesProvider` | `FutureProvider` | Loads stories with 0.8s latency |
| `feedProvider` | `StateNotifierProvider` | Manages `FeedState` (posts, pagination) |
| `navIndexProvider` | `StateProvider<int>` | Drives bottom nav |

---

## 📁 Folder Structure

```
lib/
├── main.dart                        # White system bars, ProviderScope, textScaler fix
├── models/
│   └── post_model.dart              # PostModel, UserModel, StoryModel + copyWith
├── services/
│   └── post_repository.dart         # Mock data — 1.5s latency, pagination
├── providers/
│   └── feed_provider.dart           # FeedState, FeedNotifier, navIndexProvider
├── widgets/
│   ├── top_nav_bar.dart             # AppBar: logo, notifications, DM
│   ├── bottom_nav_bar.dart          # 5-tab nav with custom Reels icon
│   ├── stories_tray.dart            # Gradient/grey story rings, Your Story
│   ├── post_card.dart               # Full post + double-tap heart animation
│   ├── post_carousel.dart           # PageView + dots + counter badge
│   ├── pinch_zoom_overlay.dart      # OverlayEntry pinch-zoom + spring-back
│   └── shimmer_loader.dart          # Skeleton shimmer loading
└── screens/
    ├── main_shell.dart              # IndexedStack + bottom nav
    ├── home_feed_screen.dart        # Feed + infinite scroll
    ├── explore_screen.dart          # Search bar + mosaic grid
    ├── new_post_screen.dart         # New post UI
    ├── reels_screen.dart            # Reels thumbnail grid
    └── profile_screen.dart          # Stats, bio, highlights, post grid tabs
```

---

## ✅ Feature Checklist

**System UI & Safe Area**
- White status bar + dark icons ✅
- White Android nav bar + dark icons ✅
- `AnnotatedRegion` wraps entire app ✅
- `SafeArea` on all screens ✅
- `textScaler: noScaling` (prevents layout breaks) ✅
- Portrait lock ✅

**Home Feed**
- Top bar: logo, notifications, DM ✅
- Stories tray with gradient/grey/seen rings ✅
- Verified badge on usernames ✅
- Single + carousel posts ✅
- Carousel dots + counter badge ✅
- **Double-tap to like** with heart flash ✅
- Like/Save with scale animations ✅
- "Liked by name and X others" ✅
- Pinch-to-Zoom + spring-back ✅
- 3s floating Snackbar for unimplemented actions ✅
- Shimmer skeleton (1.5s) ✅
- Infinite scroll + pagination ✅
- "You're all caught up" end state ✅
- `cached_network_image` caching ✅

**Navigation**
- Bottom nav: Home / Search / + / Reels / Profile ✅
- `IndexedStack` keeps all tabs alive ✅
- Custom Reels icon via `CustomPainter` ✅

**Other Screens**
- Explore: search bar + Instagram mosaic grid ✅
- New Post: Library/Photo/Video tabs ✅
- Reels: 2-col grid + gradient overlay + view counts ✅
- Profile: avatar, stats, bio, highlights, 3-tab grid ✅

---

## 🚀 How to Run

```bash
git clone https://github.com/YOUR_USERNAME/instagram_feed.git
cd instagram_feed
flutter pub get
flutter run --release
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_riverpod` | ^2.4.9 | State management |
| `cached_network_image` | ^3.3.1 | Memory + disk image caching |
| `shimmer` | ^3.0.0 | Skeleton loading effect |

---

## 🎥 Demo Recording Checklist

1. Launch → shimmer for 1.5s → feed appears
2. Stories → horizontal scroll, gradient vs grey rings
3. Infinite scroll → spinner → 10 new posts append
4. Double-tap any image → white heart flash animation
5. Like / Save → scale animation, state toggle, count update
6. Pinch-to-Zoom → floats above UI, springs back on release
7. Comment/Share/••• → dark floating Snackbar (3s)
8. All 5 bottom nav tabs
9. Profile screen → stats, bio, highlights, grid tabs
10. Scroll to 50 posts → "You're all caught up"

---

## 🧠 Key Technical Decisions

1. **`AnnotatedRegion<SystemUiOverlayStyle>` at root** — forces white status bar and white Android nav bar on every screen, regardless of widget rebuilds.

2. **`MediaQuery.copyWith(textScaler: TextScaler.noScaling)`** — prevents system font-size settings from breaking pixel-precise layouts, exactly like the real Instagram app.

3. **`IndexedStack` in MainShell** — all 5 screens stay alive in memory; no scroll reset on tab switch.

4. **`_DoubleTapMedia` double-tap heart** — `TweenSequence` drives the scale-in, hold, fade-out in one `AnimationController` — no timers needed.

5. **`PinchZoomOverlay` with `OverlayEntry`** — zoomed image renders above everything including AppBar and BottomNav, exactly like Instagram.

6. **`ValueKey(post.id)` on PostCard** — Flutter's reconciler reuses widget subtrees during pagination; unchanged cards never rebuild.

7. **`PostModel.copyWith()` immutability** — only the toggled card triggers a Riverpod rebuild; all others stay unchanged.
