# ShopLite — Flutter E-Commerce App

A clean, functional e-commerce app built with Flutter. Browse products, view detailed information, and manage a shopping cart — all with a polished Material 3 UI.

---

## a. Framework Choice & Why

**Flutter (Dart)** was chosen because:
- **Cross-platform**: Single codebase targets iOS, Android, Web.
- **Riverpod**: Used for state management. Riverpod is compile-safe, testable, and avoids the boilerplate of BLoC while being far more scalable than plain `setState` or `Provider`. `FutureProvider` handles async product fetching (loading/error/data states automatically), while `NotifierProvider` manages mutable cart state.
- **Material 3**: Flutter's updated design system gives a modern, consistent UI out of the box.
- `http` for simple, lightweight REST calls and `cached_network_image` for efficient product image loading with disk caching.

---

## b. How to Run From Scratch

### Prerequisites
- Flutter SDK ≥ 3.11.0 ([install guide](https://flutter.dev/docs/get-started/install))
- A connected device or emulator (iOS Simulator / Android Emulator)

### Steps

```bash
# 1. Navigate to the project
cd e_comm_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

To run on a specific device:
```bash
flutter devices               # list available devices
flutter run -d <device-id>
```

---

## c. Known Limitations

- **No persistence**: Cart data is in-memory only and is lost on app restart.
- **No authentication**: There is no login/signup flow.
- **Single category filter**: The product listing shows all categories together with no filter/sort controls (fakestoreapi provides 20 products across 4 categories).
- **Checkout is simulated**: Tapping "Checkout" shows a confirmation dialog only; no real payment processing occurs.
- **No pagination**: All 20 products are fetched in a single request. A real app would need paginated loading.
- **Network dependency**: The app requires internet access to fetch products. Offline mode is not supported.

---

## d. What I'd Improve With More Time

| Area | Improvement |
|---|---|
| **Persistence** | Use `shared_preferences` or `hive` to persist cart across sessions |
| **Search & Filter** | Add a search bar and category filter chips on the product listing |
| **Wishlist** | Save favourite items with a heart button on each product card |
| **Auth** | Email/Google login with Firebase Auth |
| **Real Checkout** | Integrate Stripe or Razorpay for actual payment processing |
| **Animations** | Hero animations between product card and detail screen |
| **Unit Tests** | Test `CartNotifier` logic and `ProductService` with mock HTTP client |
| **Offline Support** | Cache products locally so the app works without internet |
| **Product Reviews** | Show full review list using the fakestoreapi ratings |
| **Accessibility** | Add semantic labels and ensure WCAG AA color contrast |

---

## Project Structure

```
lib/
├── main.dart                   # App entry point, ProviderScope, theme
├── models/
│   ├── product.dart            # Product + Rating models
│   └── cart_item.dart          # CartItem model with lineTotal
├── services/
│   └── product_service.dart    # HTTP API calls with error handling
├── providers/
│   ├── products_provider.dart  # FutureProvider for product list
│   └── cart_provider.dart      # NotifierProvider for cart state
├── screens/
│   ├── product_listing_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
├── components/
│   ├── product_card.dart
│   ├── cart_item_tile.dart
│   ├── app_error_widget.dart
│   └── loading_widget.dart
└── navigation/
    └── app_shell.dart          # Bottom NavigationBar with cart badge
```
