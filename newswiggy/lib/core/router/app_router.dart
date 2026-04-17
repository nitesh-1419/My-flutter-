import 'package:flutter/material.dart';

import 'package:newswiggy/models/category.dart';
import 'package:newswiggy/models/order.dart';
import 'package:newswiggy/models/product.dart';
import 'package:newswiggy/views/screens/auth/login_screen.dart';
import 'package:newswiggy/views/screens/auth/otp_screen.dart';
import 'package:newswiggy/views/screens/cart/cart_screen.dart';
import 'package:newswiggy/views/screens/category/category_screen.dart';
import 'package:newswiggy/views/screens/checkout/checkout_screen.dart';
import 'package:newswiggy/views/screens/home/home_screen.dart';
import 'package:newswiggy/views/screens/order/order_success_screen.dart';
import 'package:newswiggy/views/screens/order/order_tracking_screen.dart';
import 'package:newswiggy/views/screens/product/product_detail_screen.dart';
import 'package:newswiggy/views/screens/splash_screen.dart';
import 'package:newswiggy/views/screens/search/search_screen.dart';

class AppRouter {
  const AppRouter._();

  static const splash = '/';
  static const login = '/login';
  static const otp = '/otp';
  static const home = '/home';
  static const category = '/category';
  static const product = '/product';
  static const cart = '/cart';
  static const checkout = '/checkout';
  static const orderSuccess = '/order-success';
  static const tracking = '/tracking';
  static const search = '/search';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen(), settings);
      case login:
        return _buildRoute(const LoginScreen(), settings);
      case otp:
        final args = settings.arguments! as OtpScreenArgs;
        return _buildRoute(OtpScreen(args: args), settings);
      case home:
        return _buildRoute(const HomeScreen(), settings);
      case category:
        final args = settings.arguments! as CategoryScreenArgs;
        return _buildRoute(CategoryScreen(args: args), settings);
      case product:
        final args = settings.arguments! as ProductDetailArgs;
        return _buildRoute(ProductDetailScreen(args: args), settings);
      case cart:
        return _buildRoute(const CartScreen(), settings);
      case checkout:
        return _buildRoute(const CheckoutScreen(), settings);
      case orderSuccess:
        final args = settings.arguments! as OrderSuccessArgs;
        return _buildRoute(OrderSuccessScreen(args: args), settings);
      case tracking:
        final args = settings.arguments! as TrackingScreenArgs;
        return _buildRoute(OrderTrackingScreen(args: args), settings);
      case search:
        return _buildRoute(const SearchScreen(), settings);
      default:
        return _buildRoute(const SplashScreen(), settings);
    }
  }

  static PageRoute<dynamic> _buildRoute(
    Widget child,
    RouteSettings settings,
  ) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 340),
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, page) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.04, 0),
              end: Offset.zero,
            ).animate(curved),
            child: page,
          ),
        );
      },
    );
  }
}

class OtpScreenArgs {
  const OtpScreenArgs({required this.identifier});

  final String identifier;
}

class CategoryScreenArgs {
  const CategoryScreenArgs({required this.category});

  final Category category;
}

class ProductDetailArgs {
  const ProductDetailArgs({required this.product});

  final Product product;
}

class OrderSuccessArgs {
  const OrderSuccessArgs({required this.order});

  final OrderModel order;
}

class TrackingScreenArgs {
  const TrackingScreenArgs({required this.order});

  final OrderModel order;
}
