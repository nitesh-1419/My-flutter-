# Swiggy Instamart Clone - Development Plan

## Step 1: Project Setup ✅
- [x] Update pubspec.yaml with dependencies
- [x] Create folder structure
- [x] Mock data JSON

## Step 2: Models
- [ ] lib/models/product.dart
- [ ] lib/models/category.dart
- [ ] lib/models/cart_item.dart
- [ ] lib/models/order.dart
- [ ] lib/models/user.dart

## Step 3: Providers/State
- [ ] lib/providers/auth_provider.dart
- [ ] lib/providers/cart_provider.dart
- [ ] lib/providers/catalog_provider.dart

## Step 4: Services
- [ ] lib/services/auth_service.dart (fake)
- [ ] lib/services/mock_data.dart

## Step 5: Widgets (Reusable)
- [ ] lib/widgets/product_card.dart
- [ ] lib/widgets/quantity_stepper.dart
- [ ] lib/widgets/price_text.dart
- [ ] lib/widgets/search_bar.dart
- [ ] lib/widgets/banner_carousel.dart
- [ ] lib/widgets/app_button.dart

## Step 6: Views/Screens
- [ ] lib/views/splash/splash_screen.dart
- [ ] lib/views/auth/login_screen.dart
- [ ] lib/views/auth/otp_screen.dart
- [ ] lib/views/home/home_screen.dart (address, search, categories, banners, products)
- [ ] lib/views/category_products/category_products_screen.dart
- [ ] lib/views/product_detail/product_detail_screen.dart
- [ ] lib/views/cart/cart_screen.dart
- [ ] lib/views/checkout/checkout_screen.dart
- [ ] lib/views/order_success/order_success_screen.dart
- [ ] lib/views/order_tracking/order_tracking_screen.dart

## Step 7: Main App Flow
- [ ] lib/main.dart (auth wrapper → router)
- [ ] lib/app.dart (MaterialApp routerConfig)

## Step 8: Testing & Polish
- [ ] Test all flows
- [ ] Add animations
- [ ] Responsive design
- [ ] flutter pub get && flutter run

Current: Step 1
